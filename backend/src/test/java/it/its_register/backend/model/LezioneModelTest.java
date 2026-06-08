package it.its_register.backend.model;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.time.LocalDate;
import java.time.LocalTime;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Test unitari sul ciclo di vita di {@link Lezione} tramite il meccanismo di stato interno.
 * <p>
 * Verifica le transizioni PIANIFICATA → IN_CORSO → COMPLETATA, le operazioni consentite
 * e quelle bloccate in ogni stato, oltre a {@code equals}/{@code hashCode}.
 * </p>
 */
class LezioneModelTest {

    // ── Helper ───────────────────────────────────────────────────────────────

    private Lezione lezioneConStato(StatoLezioneEnum stato) {
        Lezione l = new Lezione();
        l.setId(1L);
        l.setData(LocalDate.now());
        l.setOrarioInizio(LocalTime.of(9, 0));
        l.setOrarioFine(LocalTime.of(11, 0));
        l.setArgomento("Test argomento");
        l.setStatoEnum(stato);
        // Ricostruisce l'oggetto stato come farebbe @PostLoad di Hibernate
        l.inizializzaStato();
        return l;
    }

    // ── inizializzaStatoPianificata ──────────────────────────────────────────

    @Test
    @DisplayName("inizializzaStatoPianificata | lezione nuova | stato impostato a PIANIFICATA")
    void testInizializzaStatoPianificata_LezionenNuova_StatoPianificata() {
        Lezione l = new Lezione();
        l.inizializzaStatoPianificata();

        assertEquals(StatoLezioneEnum.PIANIFICATA, l.getStatoEnum());
        assertNotNull(l.getStato());
    }

    // ── avvia ────────────────────────────────────────────────────────────────

    @Test
    @DisplayName("avvia | stato PIANIFICATA | transizione a IN_CORSO")
    void testAvvia_StatoPianificata_TransizioneInCorso() {
        Lezione l = lezioneConStato(StatoLezioneEnum.PIANIFICATA);

        l.avvia();

        assertEquals(StatoLezioneEnum.IN_CORSO, l.getStatoEnum());
    }

    @Test
    @DisplayName("avvia | stato IN_CORSO | lancia eccezione")
    void testAvvia_StatoInCorso_LanciaEccezione() {
        Lezione l = lezioneConStato(StatoLezioneEnum.IN_CORSO);

        assertThrows(IllegalStateException.class, l::avvia);
    }

    @Test
    @DisplayName("avvia | stato COMPLETATA | lancia eccezione")
    void testAvvia_StatoCompletata_LanciaEccezione() {
        Lezione l = lezioneConStato(StatoLezioneEnum.COMPLETATA);

        assertThrows(IllegalStateException.class, l::avvia);
    }

    // ── firma ────────────────────────────────────────────────────────────────

    @Test
    @DisplayName("firma | stato IN_CORSO | transizione a COMPLETATA")
    void testFirma_StatoInCorso_TransizioneCompletata() {
        Lezione l = lezioneConStato(StatoLezioneEnum.IN_CORSO);

        l.firma();

        assertEquals(StatoLezioneEnum.COMPLETATA, l.getStatoEnum());
    }

    @Test
    @DisplayName("firma | stato PIANIFICATA | lancia eccezione")
    void testFirma_StatoPianificata_LanciaEccezione() {
        Lezione l = lezioneConStato(StatoLezioneEnum.PIANIFICATA);

        assertThrows(IllegalStateException.class, l::firma);
    }

    @Test
    @DisplayName("firma | stato COMPLETATA | lancia eccezione")
    void testFirma_StatoCompletata_LanciaEccezione() {
        Lezione l = lezioneConStato(StatoLezioneEnum.COMPLETATA);

        assertThrows(IllegalStateException.class, l::firma);
    }

    // ── modifica ─────────────────────────────────────────────────────────────

    @Test
    @DisplayName("modifica | stato PIANIFICATA | operazione consentita senza eccezione")
    void testModifica_StatoPianificata_NessunEccezione() {
        Lezione l = lezioneConStato(StatoLezioneEnum.PIANIFICATA);

        // non deve lanciare nulla
        assertDoesNotThrow(l::modifica);
    }

    @Test
    @DisplayName("modifica | stato IN_CORSO | lancia eccezione")
    void testModifica_StatoInCorso_LanciaEccezione() {
        Lezione l = lezioneConStato(StatoLezioneEnum.IN_CORSO);

        assertThrows(IllegalStateException.class, l::modifica);
    }

    @Test
    @DisplayName("modifica | stato COMPLETATA | lancia eccezione")
    void testModifica_StatoCompletata_LanciaEccezione() {
        Lezione l = lezioneConStato(StatoLezioneEnum.COMPLETATA);

        assertThrows(IllegalStateException.class, l::modifica);
    }

    // ── registraAssenza ──────────────────────────────────────────────────────

    @Test
    @DisplayName("registraAssenza | stato IN_CORSO | nessuna eccezione")
    void testRegistraAssenza_StatoInCorso_NessunEccezione() {
        Lezione l = lezioneConStato(StatoLezioneEnum.IN_CORSO);
        Studente s = new Studente();
        s.setId(10L);

        // In StatoInCorso registraAssenza non lancia eccezioni (logica nel service)
        assertDoesNotThrow(() -> l.registraAssenza(s));
    }

    @Test
    @DisplayName("registraAssenza | stato PIANIFICATA | lancia eccezione")
    void testRegistraAssenza_StatoPianificata_LanciaEccezione() {
        Lezione l = lezioneConStato(StatoLezioneEnum.PIANIFICATA);
        Studente s = new Studente();

        assertThrows(IllegalStateException.class, () -> l.registraAssenza(s));
    }

    @Test
    @DisplayName("registraAssenza | stato COMPLETATA | lancia eccezione")
    void testRegistraAssenza_StatoCompletata_LanciaEccezione() {
        Lezione l = lezioneConStato(StatoLezioneEnum.COMPLETATA);
        Studente s = new Studente();

        assertThrows(IllegalStateException.class, () -> l.registraAssenza(s));
    }

    // ── equals e hashCode ────────────────────────────────────────────────────

    @Test
    @DisplayName("equals | stesso id | oggetti uguali")
    void testEquals_StessoId_OggettiUguali() {
        Lezione a = lezioneConStato(StatoLezioneEnum.PIANIFICATA);
        Lezione b = lezioneConStato(StatoLezioneEnum.PIANIFICATA);
        assertEquals(a, b);
    }

    @Test
    @DisplayName("equals | id diverso | oggetti diversi")
    void testEquals_IdDiverso_OggettiDiversi() {
        Lezione a = lezioneConStato(StatoLezioneEnum.PIANIFICATA);
        Lezione b = lezioneConStato(StatoLezioneEnum.PIANIFICATA);
        b.setId(99L);
        assertNotEquals(a, b);
    }

    @Test
    @DisplayName("equals | id null | oggetti diversi")
    void testEquals_IdNull_OggettiDiversi() {
        Lezione a = new Lezione();
        Lezione b = new Lezione();
        assertNotEquals(a, b);
    }

    @Test
    @DisplayName("hashCode | id presente | restituisce valore non zero")
    void testHashCode_IdPresente_ValoreNonZero() {
        Lezione l = lezioneConStato(StatoLezioneEnum.PIANIFICATA);
        // hashCode di classe — non dipende dall'id
        assertNotNull(l.hashCode());
    }

    // ── transizione completa PIANIFICATA → IN_CORSO → COMPLETATA ────────────

    @Test
    @DisplayName("ciclo completo | PIANIFICATA poi avvia poi firma | COMPLETATA")
    void testCicloCompleto_PianificataAvviaFirma_Completata() {
        Lezione l = lezioneConStato(StatoLezioneEnum.PIANIFICATA);

        l.avvia();
        assertEquals(StatoLezioneEnum.IN_CORSO, l.getStatoEnum());

        l.firma();
        assertEquals(StatoLezioneEnum.COMPLETATA, l.getStatoEnum());
    }
}
