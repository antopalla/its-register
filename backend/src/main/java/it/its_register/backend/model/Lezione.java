package it.its_register.backend.model;

import it.its_register.backend.pattern.state.StatoCompletata;
import it.its_register.backend.pattern.state.StatoInCorso;
import it.its_register.backend.pattern.state.StatoLezione;
import it.its_register.backend.pattern.state.StatoPianificata;
import jakarta.persistence.*;
import lombok.*;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.List;

/**
 * Lezione pianificata o svolta nell'ambito di un modulo di un'edizione.
 * <p>
 * Il ciclo di vita è gestito dal pattern State (PIANIFICATA --> IN_CORSO --> COMPLETATA).
 * Lo stato corrente è persistito come stringa ({@code statoEnum}), mentre l'oggetto
 * {@link StatoLezione} è {@code @Transient} e viene ricostruito da Hibernate
 * ad ogni caricamento tramite {@code @PostLoad}.
 * </p>
 * <p>
 * CASCADE DELETE su Assenze e Documenti: senza lezione queste entità figlie
 * non hanno contesto. Le Assenze NON hanno cascade dallo Studente
 * (dati di rendicontazione regionale).
 * </p>
 */
@Entity
@Table(name = "lezione")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class Lezione {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private LocalDate data;

    @Column(nullable = false)
    private LocalTime orarioInizio;

    @Column(nullable = false)
    private LocalTime orarioFine;

    @Column(nullable = false)
    private String argomento;

    /** Descrizione degli esercizi assegnati — opzionale. */
    @Column(columnDefinition = "TEXT")
    private String esercizi;

    @Enumerated(EnumType.STRING)
    @Column(name = "stato_enum", nullable = false)
    private StatoLezioneEnum statoEnum;

    /**
     * Flag usato dallo scheduler LezionImminenteScheduler per evitare
     * di inviare la notifica più di una volta per la stessa lezione.
     */
    @Column(nullable = false)
    @Builder.Default
    private boolean notificaInviata = false;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "modulo_id", nullable = false)
    private Modulo modulo;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "edizione_id", nullable = false)
    private Edizione edizione;

    /**
     * Tutor che ha avviato o firmato la lezione; null se non ancora assegnato o se ADMIN.
     */
    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "tutore_id")
    private Utente tutore;

    /**
     * Snapshot del codice fiscale del tutor al momento della creazione/avvio della lezione.
     * Denormalizzato per garantire la presenza del CF nell'export siciliafse1420
     * anche se il profilo utente viene modificato successivamente.
     */
    @Column(name = "cf_tutor", length = 16)
    private String cfTutor;

    @OneToMany(mappedBy = "lezione", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<Assenza> assenze = new ArrayList<>();

    @OneToMany(mappedBy = "lezione", cascade = CascadeType.ALL, orphanRemoval = true)
    @Builder.Default
    private List<Documento> documenti = new ArrayList<>();

    // L'oggetto stato NON è persistito — Hibernate lo ricostruisce al @PostLoad
    @Transient
    private StatoLezione stato;

    /**
     * Ricostruisce l'oggetto stato dopo che Hibernate carica la lezione dal DB.
     * Senza questo, i metodi delegati (avvia, firma, ecc.) lancierebbero NullPointerException.
     */
    @PostLoad
    protected void inizializzaStato() {
        this.stato = switch (statoEnum) {
            case IN_CORSO   -> new StatoInCorso();
            case COMPLETATA -> new StatoCompletata();
            default         -> new StatoPianificata();
        };
    }

    /**
     * Inizializzazione esplicita per lezioni nuove (non caricate dal DB).
     * Necessaria perché @PostLoad non scatta su entity costruite con {@code new} o builder.
     */
    public void inizializzaStatoPianificata() {
        this.statoEnum = StatoLezioneEnum.PIANIFICATA;
        this.stato = new StatoPianificata();
    }

    // ===== Deleghe al pattern State =====

    /**
     * Transizione PIANIFICATA --> IN_CORSO. Lancia IllegalStateException se non PIANIFICATA.
     * Dopo la transizione aggiorna l'oggetto stato per riflettere il nuovo statoEnum.
     */
    public void avvia() {
        stato.avvia(this);
        // @PostLoad non scatta dopo la transizione — aggiorna l'oggetto stato manualmente
        inizializzaStato();
    }

    /**
     * Transizione IN_CORSO --> COMPLETATA. Lancia IllegalStateException se non IN_CORSO.
     * Dopo la transizione aggiorna l'oggetto stato.
     */
    public void firma() {
        stato.completa(this);
        inizializzaStato();
    }

    /** Modifica consentita solo in stato PIANIFICATA. */
    public void modifica() {
        stato.modifica(this);
    }

    /** Registrazione assenza consentita solo in stato IN_CORSO. */
    public void registraAssenza(Studente studente) {
        stato.registraAssenza(this, studente);
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof Lezione that)) return false;
        return id != null && id.equals(that.id);
    }

    @Override
    public int hashCode() {
        return getClass().hashCode();
    }
}
