package it.its_register.backend.pattern.template;

import it.its_register.backend.model.Docente;
import it.its_register.backend.model.Lezione;
import it.its_register.backend.model.Modulo;
import it.its_register.backend.model.Studente;
import it.its_register.backend.model.Voto;

import java.time.LocalDate;
import java.util.List;
import java.util.Map;

/**
 * Oggetto dati recuperato da {@code fetchData()} e passato a {@code buildDocument()}.
 * <p>
 * Contiene tutti i campi necessari alle tre sottoclassi di
 * {@link AbstractDocumentoGenerator}. Ogni sottoclasse popola solo i campi
 * che servono al proprio documento; gli altri rimangono null.
 * </p>
 */
public class ModuloData {

    private Modulo modulo;
    private Docente docente;
    private Integer oreAssegnate;
    private LocalDate dataFirma;
    private String nomeEdizione;

    /** Usato da ProgrammaDidatticoGenerator: lezioni svolte con argomenti. */
    private List<Lezione> lezioniSvolte;

    /** Usato da ValutazioneAulaGenerator: voti per studente. */
    private Map<Studente, List<Voto>> votiPerStudente;

    /** Usato da ValutazioneAulaGenerator: percentuale presenze per studente. */
    private Map<Studente, Double> percentualePresenzePerStudente;

    /** Usato da SchedaStudenteGenerator: singolo studente per la scheda individuale. */
    private Studente studenteSingolo;

    /** Usato da SchedaStudenteGenerator: voti del singolo studente. */
    private List<Voto> votiStudente;

    /** Usato da SchedaStudenteGenerator: percentuale presenze del singolo studente. */
    private Double percentualeStudente;

    // Builder per costruzione fluente

    public static Builder builder() { return new Builder(); }

    public static class Builder {
        private final ModuloData data = new ModuloData();

        public Builder modulo(Modulo modulo)            { data.modulo = modulo; return this; }
        public Builder docente(Docente docente)         { data.docente = docente; return this; }
        public Builder oreAssegnate(Integer ore)        { data.oreAssegnate = ore; return this; }
        public Builder dataFirma(LocalDate data)        { this.data.dataFirma = data; return this; }
        public Builder nomeEdizione(String nome)        { data.nomeEdizione = nome; return this; }
        public Builder lezioniSvolte(List<Lezione> l)   { data.lezioniSvolte = l; return this; }
        public Builder votiPerStudente(Map<Studente, List<Voto>> v) { data.votiPerStudente = v; return this; }
        public Builder percentualePresenze(Map<Studente, Double> p) { data.percentualePresenzePerStudente = p; return this; }
        public Builder studenteSingolo(Studente s)                   { data.studenteSingolo = s; return this; }
        public Builder votiStudente(List<Voto> v)                    { data.votiStudente = v; return this; }
        public Builder percentualeStudente(Double p)                 { data.percentualeStudente = p; return this; }

        public ModuloData build() { return data; }
    }

    // Getter
    public Modulo getModulo()             { return modulo; }
    public Docente getDocente()           { return docente; }
    public Integer getOreAssegnate()      { return oreAssegnate; }
    public LocalDate getDataFirma()       { return dataFirma; }
    public String getNomeEdizione()       { return nomeEdizione; }
    public List<Lezione> getLezioniSvolte() { return lezioniSvolte; }
    public Map<Studente, List<Voto>> getVotiPerStudente() { return votiPerStudente; }
    public Map<Studente, Double> getPercentualePresenzePerStudente() { return percentualePresenzePerStudente; }
    public Studente getStudenteSingolo()        { return studenteSingolo; }
    public List<Voto> getVotiStudente()         { return votiStudente; }
    public Double getPercentualeStudente()      { return percentualeStudente; }
}
