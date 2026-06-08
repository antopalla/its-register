package it.its_register.backend.pattern.template;

import java.util.ArrayList;
import java.util.List;

/**
 * Struttura logica del documento costruita da {@code buildDocument()} e
 * passata a {@code serialize()} per la conversione in PDF.
 * <p>
 * Rinominata da {@code Document} per evitare conflitti con la classe
 * omonima di Apache PDFBox.
 * </p>
 */
public class DocumentoGenerato {

    private String titolo;
    private String sottotitolo;
    private final List<SezioneDocumento> sezioni = new ArrayList<>();

    public static Builder builder() { return new Builder(); }

    public static class Builder {
        private final DocumentoGenerato doc = new DocumentoGenerato();

        public Builder titolo(String titolo)           { doc.titolo = titolo; return this; }
        public Builder sottotitolo(String sottotitolo) { doc.sottotitolo = sottotitolo; return this; }
        public Builder sezione(String intestazione, String contenuto) {
            doc.sezioni.add(new SezioneDocumento(intestazione, contenuto));
            return this;
        }
        public DocumentoGenerato build() { return doc; }
    }

    public String getTitolo()                    { return titolo; }
    public String getSottotitolo()               { return sottotitolo; }
    public List<SezioneDocumento> getSezioni()   { return sezioni; }

    /** Singola sezione del documento con intestazione e contenuto testuale. */
    public record SezioneDocumento(String intestazione, String contenuto) {}
}
