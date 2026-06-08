package it.its_register.backend.pattern.template;

import lombok.extern.slf4j.Slf4j;
import org.apache.pdfbox.pdmodel.PDDocument;
import org.apache.pdfbox.pdmodel.PDPage;
import org.apache.pdfbox.pdmodel.PDPageContentStream;
import org.apache.pdfbox.pdmodel.common.PDRectangle;
import org.apache.pdfbox.pdmodel.font.PDType1Font;
import org.apache.pdfbox.pdmodel.font.Standard14Fonts;

import java.io.ByteArrayOutputStream;
import java.text.Normalizer;

/**
 * Classe astratta che definisce l'algoritmo fisso di generazione dei documenti
 * di chiusura modulo secondo il pattern Template Method.
 * <p>
 * L'algoritmo in {@link #generate(Long, Long)} è definito in questa classe e
 * non deve essere sovrascritto dalle sottoclassi. Le sottoclassi implementano
 * solo i passi variabili:
 * <ul>
 *   <li>{@link #fetchData(Long, Long)}: recupera i dati specifici dal DB</li>
 *   <li>{@link #buildDocument(ModuloData)}: costruisce la struttura logica del documento</li>
 * </ul>
 * Il passo invariante {@link #serialize(DocumentoGenerato)} è implementato qui
 * una volta sola usando Apache PDFBox.
 * </p>
 */
@Slf4j
public abstract class AbstractDocumentoGenerator {

    /**
     * Algoritmo fisso — non sovrascrivibile per convenzione.
     * Esegue in sequenza: fetchData --> buildDocument --> serialize.
     *
     * @param moduloId   l'ID del modulo per cui generare il documento
     * @param edizioneId l'ID dell'edizione (necessario per ancorare la lista studenti)
     * @return i byte del PDF generato
     * @throws Exception se il modulo non esiste o la serializzazione fallisce
     */
    public byte[] generate(Long moduloId, Long edizioneId) {
        log.info("Generazione documento per moduloId={} edizioneId={} ({})", moduloId, edizioneId, getClass().getSimpleName());

        // Passo 1 — recupero dei dati: la sottoclasse interroga il DB e
        // restituisce un ModuloData, costruito con il suo builder fluente.
        ModuloData data = fetchData(moduloId, edizioneId);

        // Passo 2 — costruzione della struttura logica: la sottoclasse usa
        // DocumentoGenerato.builder() per assemblare titolo, sottotitolo e sezioni
        // senza toccare ancora nulla di PDFBox.
        DocumentoGenerato doc = buildDocument(data);

        // Passo 3 — serializzazione: passo invariante, implementato qui una sola
        // volta per tutte le sottoclassi. Usa Apache PDFBox per produrre il PDF.
        return serialize(doc);
    }
    /**
     * Variante con terzo parametro per i generatori che necessitano di un'entità
     * aggiuntiva (es. lo studente per la scheda di valutazione individuale).
     * <p>
     * L'algoritmo è identico alla versione a due parametri:
     * fetchData --> buildDocument --> serialize.
     * </p>
     *
     * @param moduloId   l'ID del modulo
     * @param edizioneId l'ID dell'edizione
     * @param entityId   l'ID dell'entità aggiuntiva (es. studenteId)
     * @return i byte del PDF generato
     */
    public byte[] generate(Long moduloId, Long edizioneId, Long entityId) {
        log.info("Generazione documento per moduloId={} edizioneId={} entityId={} ({})",
                moduloId, edizioneId, entityId, getClass().getSimpleName());

        // Passo 1 — recupero dati con il terzo parametro disponibile alla sottoclasse.
        ModuloData data = fetchData(moduloId, edizioneId, entityId);

        // Passo 2 — costruzione struttura logica (invariante rispetto al numero di param).
        DocumentoGenerato doc = buildDocument(data);

        // Passo 3 — serializzazione PDF (sempre invariante).
        return serialize(doc);
    }

    /**
     * Variante a tre parametri di {@link #fetchData(Long, Long)}.
     * Implementazione di default: ignora {@code entityId} e delega alla versione a due param.
     * Le sottoclassi che necessitano del terzo parametro devono sovrascrivere questo metodo.
     *
     * @param moduloId   l'ID del modulo
     * @param edizioneId l'ID dell'edizione
     * @param entityId   l'ID dell'entità aggiuntiva (da usare nella sottoclasse)
     * @return i dati strutturati pronti per buildDocument
     */
    protected ModuloData fetchData(Long moduloId, Long edizioneId, Long entityId) {
        return fetchData(moduloId, edizioneId);
    }


    /**
     * Ogni sottoclasse sa cosa serve al proprio tipo di documento.
     *
     * @param moduloId   l'ID del modulo
     * @param edizioneId l'ID dell'edizione (usato per ancorare la lista studenti)
     * @return i dati strutturati pronti per buildDocument
     * @throws Exception se il modulo o i dati correlati non esistono
     */
    protected abstract ModuloData fetchData(Long moduloId, Long edizioneId);

    /**
     * Costruisce la struttura logica del documento a partire dai dati.
     * Non produce ancora il PDF — solo la rappresentazione ad alto livello.
     *
     * @param data i dati recuperati da fetchData
     * @return la struttura del documento con titolo, sottotitolo e sezioni
     */
    protected abstract DocumentoGenerato buildDocument(ModuloData data);

    /**
     * Serializza il documento in PDF. Passo invariante — identico per tutte
     * le sottoclassi. Usa Apache PDFBox per produrre un PDF A4 con supporto
     * multi-pagina: quando lo spazio verticale si esaurisce, viene creata
     * automaticamente una nuova pagina.
     *
     * @param doc la struttura logica del documento
     * @return i byte del file PDF
     */
    private byte[] serialize(DocumentoGenerato doc) {
        try (PDDocument pdf = new PDDocument()) {
            PDType1Font fontTitolo  = new PDType1Font(Standard14Fonts.FontName.HELVETICA_BOLD);
            PDType1Font fontCorpo   = new PDType1Font(Standard14Fonts.FontName.HELVETICA);

            float margine = 50;

            // --- Prima pagina ---
            PDPage pagina = new PDPage(PDRectangle.A4);
            pdf.addPage(pagina);
            PDPageContentStream cs = new PDPageContentStream(pdf, pagina);
            float y = pagina.getMediaBox().getHeight() - margine;

            // Titolo
            cs.beginText();
            cs.setFont(fontTitolo, 14);
            cs.newLineAtOffset(margine, y);
            cs.showText(normalizzaTesto(doc.getTitolo()));
            cs.endText();
            y -= 25;

            // Sottotitolo
            if (doc.getSottotitolo() != null) {
                cs.beginText();
                cs.setFont(fontCorpo, 11);
                cs.newLineAtOffset(margine, y);
                cs.showText(normalizzaTesto(doc.getSottotitolo()));
                cs.endText();
                y -= 20;
            }

            y -= 10;

            // Sezioni — con supporto multi-pagina
            for (DocumentoGenerato.SezioneDocumento sezione : doc.getSezioni()) {
                // Controlla se c'è spazio per almeno l'intestazione + 1 riga
                if (y < margine + 40) {
                    cs.close();
                    pagina = new PDPage(PDRectangle.A4);
                    pdf.addPage(pagina);
                    cs = new PDPageContentStream(pdf, pagina);
                    y = pagina.getMediaBox().getHeight() - margine;
                }

                // Intestazione sezione
                cs.beginText();
                cs.setFont(fontTitolo, 11);
                cs.newLineAtOffset(margine, y);
                cs.showText(normalizzaTesto(sezione.intestazione()));
                cs.endText();
                y -= 15;

                // Contenuto sezione — tronca le righe troppo lunghe
                if (sezione.contenuto() != null) {
                    for (String riga : sezione.contenuto().split("\n")) {
                        if (y < margine + 20) {
                            // Nuova pagina
                            cs.close();
                            pagina = new PDPage(PDRectangle.A4);
                            pdf.addPage(pagina);
                            cs = new PDPageContentStream(pdf, pagina);
                            y = pagina.getMediaBox().getHeight() - margine;
                        }
                        cs.beginText();
                        cs.setFont(fontCorpo, 10);
                        cs.newLineAtOffset(margine + 10, y);
                        String rigaTroncata = riga.length() > 100 ? riga.substring(0, 100) + "..." : riga;
                        cs.showText(normalizzaTesto(rigaTroncata));
                        cs.endText();
                        y -= 14;
                    }
                }
                y -= 10;
            }

            cs.close();

            ByteArrayOutputStream out = new ByteArrayOutputStream();
            pdf.save(out);
            return out.toByteArray();
        } catch (java.io.IOException e) {
            throw new RuntimeException("Errore generazione PDF documento chiusura modulo", e);
        }
    }

    /**
     * Normalizza il testo rimuovendo caratteri non supportati da WinAnsiEncoding
     * (PDType1Font). Sostituisce le lettere accentate italiane con il relativo
     * carattere base ASCII in modo che PDFBox non lanci IllegalArgumentException.
     *
     * @param testo il testo da normalizzare
     * @return il testo con soli caratteri compatibili WinAnsi
     */
    private String normalizzaTesto(String testo) {
        if (testo == null) return "";
        String normalizzato = Normalizer.normalize(testo, Normalizer.Form.NFD)
                .replaceAll("\\p{M}", "");
        return normalizzato.replaceAll("[^\\x20-\\x7E]", "?");
    }
}
