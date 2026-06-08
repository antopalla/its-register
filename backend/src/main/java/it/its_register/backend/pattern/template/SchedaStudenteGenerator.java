package it.its_register.backend.pattern.template;

import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.model.Studente;
import it.its_register.backend.model.TipoVoto;
import it.its_register.backend.model.Voto;
import it.its_register.backend.repository.ModuloRepository;
import it.its_register.backend.repository.StudenteRepository;
import it.its_register.backend.repository.VotoRepository;
import it.its_register.backend.service.definition.PresenzaService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * Genera la scheda di valutazione individuale per un singolo studente.
 * <p>
 * Sottoclasse concreta di {@link AbstractDocumentoGenerator} che implementa
 * il passo variabile a tre parametri: recupera i voti e le presenze per
 * il modulo/edizione/studente e costruisce una {@link DocumentoGenerato}
 * con le sezioni "Voti" e "Presenze".
 * </p>
 * <p>
 * Il metodo {@code generate(Long, Long, Long)} (moduloId, edizioneId, studenteId)
 * è quello da usare; la variante a due parametri non è supportata.
 * </p>
 */
@Component
@RequiredArgsConstructor
public class SchedaStudenteGenerator extends AbstractDocumentoGenerator {

    private final ModuloRepository  moduloRepository;
    private final StudenteRepository studenteRepository;
    private final VotoRepository    votoRepository;
    private final PresenzaService   presenzaService;

    /**
     * Recupera modulo, studente, voti e percentuale presenze.
     *
     * @param moduloId   l'ID del modulo
     * @param edizioneId l'ID dell'edizione (usato per il calcolo presenze)
     * @param studenteId l'ID dello studente
     * @return i dati strutturati pronti per {@link #buildDocument(ModuloData)}
     * @throws ResourceNotFoundException se il modulo o lo studente non esistono
     */
    @Override
    @Transactional(readOnly = true)
    protected ModuloData fetchData(Long moduloId, Long edizioneId, Long studenteId) {
        var modulo   = moduloRepository.findById(moduloId)
                .orElseThrow(() -> new ResourceNotFoundException("Modulo", moduloId));
        var studente = studenteRepository.findById(studenteId)
                .orElseThrow(() -> new ResourceNotFoundException("Studente", studenteId));

        List<Voto> voti = votoRepository.findByStudenteIdAndModuloId(studenteId, moduloId);
        double percentualePresenze = presenzaService.calcolaPercentualePresenze(studenteId, moduloId);

        return ModuloData.builder()
                .modulo(modulo)
                .studenteSingolo(studente)
                .votiStudente(voti)
                .percentualeStudente(percentualePresenze)
                .build();
    }

    /**
     * Costruisce la struttura logica della scheda con le sezioni Voti e Presenze.
     *
     * @param data i dati recuperati da {@link #fetchData(Long, Long, Long)}
     * @return la struttura del documento pronta per la serializzazione PDF
     */
    @Override
    protected DocumentoGenerato buildDocument(ModuloData data) {
        Studente studente = data.getStudenteSingolo();
        List<Voto> voti   = data.getVotiStudente();

        // Riga voto IN_ITINERE
        Voto inItinere = voti == null ? null : voti.stream()
                .filter(v -> v.getTipo() == TipoVoto.IN_ITINERE).findFirst().orElse(null);
        Voto finale = voti == null ? null : voti.stream()
                .filter(v -> v.getTipo() == TipoVoto.FINALE).findFirst().orElse(null);

        String rigaInItinere = "Voto IN_ITINERE: " +
                (inItinere != null ? String.format("%.1f", inItinere.getValore()) : "—");
        if (inItinere != null && inItinere.getNote() != null && !inItinere.getNote().isBlank()) {
            rigaInItinere += "   Note: " + inItinere.getNote();
        }
        String rigaFinale = "Voto FINALE: " +
                (finale != null ? String.format("%.1f", finale.getValore()) : "—");
        if (finale != null && finale.getNote() != null && !finale.getNote().isBlank()) {
            rigaFinale += "   Note: " + finale.getNote();
        }

        String contenutoVoti = rigaInItinere + "\n" + rigaFinale;
        String contenutoPresenze = String.format("Percentuale presenze: %.1f%%",
                data.getPercentualeStudente() != null ? data.getPercentualeStudente() : 0.0);

        return DocumentoGenerato.builder()
                .titolo("Scheda di Valutazione Studente")
                .sottotitolo("Modulo: " + data.getModulo().getNome())
                .sezione("Studente", studente.getCognome() + " " + studente.getNome())
                .sezione("Voti", contenutoVoti)
                .sezione("Presenze", contenutoPresenze)
                .build();
    }

    /**
     * Variante a due parametri non supportata per questa sottoclasse.
     * Usare {@link #generate(Long, Long, Long)} con il parametro studenteId.
     *
     * @throws UnsupportedOperationException sempre
     */
    @Override
    protected ModuloData fetchData(Long moduloId, Long edizioneId) {
        throw new UnsupportedOperationException(
                "SchedaStudenteGenerator richiede studenteId: usare generate(moduloId, edizioneId, studenteId)");
    }
}
