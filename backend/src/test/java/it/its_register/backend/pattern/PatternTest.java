package it.its_register.backend.pattern;

import it.its_register.backend.model.*;
import it.its_register.backend.pattern.command.ExportCommand;
import it.its_register.backend.pattern.command.ExportQueue;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.time.LocalDate;
import java.time.LocalTime;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Test per lo stato della Lezione (macchina a stati) e per il builder di Notifica.
 * Verifica le transizioni di stato consentite/bloccate e la costruzione corretta delle notifiche.
 * I test di validazione sul builder manuale sono stati rimossi con la migrazione a Lombok @Builder.
 */
class PatternTest {

    @Test
    @DisplayName("avvia | lezione in stato PIANIFICATA | stato diventa IN_CORSO")
    void testAvvia_LezionePianificata_StatoDiventaInCorso() {
        Lezione l = buildLezione();
        l.avvia();
        assertEquals(StatoLezioneEnum.IN_CORSO, l.getStatoEnum());
    }

    @Test
    @DisplayName("modifica | lezione in stato PIANIFICATA | operazione consentita senza eccezione")
    void testModifica_LezionePianificata_OperazioneConsentita() {
        Lezione l = buildLezione();
        assertDoesNotThrow(l::modifica);
    }

    @Test
    @DisplayName("firma | lezione in stato PIANIFICATA | lancia IllegalStateException")
    void testFirma_LezionePianificata_LanciaIllegalStateException() {
        Lezione l = buildLezione();
        assertThrows(IllegalStateException.class, l::firma);
    }

    @Test
    @DisplayName("registraAssenza | lezione in stato PIANIFICATA | lancia IllegalStateException")
    void testRegistraAssenza_LezionePianificata_LanciaIllegalStateException() {
        Lezione l = buildLezione();
        assertThrows(IllegalStateException.class, () -> l.registraAssenza(new Studente()));
    }

    @Test
    @DisplayName("firma | lezione in stato IN_CORSO | stato diventa COMPLETATA")
    void testFirma_LezioneInCorso_StatoDiventaCompletata() {
        Lezione l = buildLezione();
        l.avvia();
        l.firma();
        assertEquals(StatoLezioneEnum.COMPLETATA, l.getStatoEnum());
    }

    @Test
    @DisplayName("registraAssenza | lezione in stato IN_CORSO | operazione consentita senza eccezione")
    void testRegistraAssenza_LezioneInCorso_OperazioneConsentita() {
        Lezione l = buildLezione();
        l.avvia();
        assertDoesNotThrow(() -> l.registraAssenza(new Studente()));
    }

    @Test
    @DisplayName("modifica | lezione in stato IN_CORSO | lancia IllegalStateException")
    void testModifica_LezioneInCorso_LanciaIllegalStateException() {
        Lezione l = buildLezione();
        l.avvia();
        assertThrows(IllegalStateException.class, l::modifica);
    }

    @Test
    @DisplayName("avvia | lezione già in stato IN_CORSO | lancia IllegalStateException")
    void testAvvia_LezioneGiaInCorso_LanciaIllegalStateException() {
        Lezione l = buildLezione();
        l.avvia();
        assertThrows(IllegalStateException.class, l::avvia);
    }

    @Test
    @DisplayName("tutte le operazioni | lezione in stato COMPLETATA | lanciano IllegalStateException")
    void testTutteLeOperazioni_LezioneCompletata_LancianoIllegalStateException() {
        Lezione l = buildLezione();
        l.avvia();
        l.firma();
        assertThrows(IllegalStateException.class, l::avvia);
        assertThrows(IllegalStateException.class, l::firma);
        assertThrows(IllegalStateException.class, l::modifica);
        assertThrows(IllegalStateException.class, () -> l.registraAssenza(new Studente()));
    }

    @Test
    @DisplayName("inizializzaStato | lezione caricata dal DB | ricostruisce lo stato e consente le transizioni")
    void testInizializzaStato_LezioneCaricaraDalDb_RicostruisceStatoEConsenteLeTrasizioni() {
        // lezione con statoEnum impostato come se caricata dal DB
        Lezione l = Lezione.builder().id(1L).argomento("Test")
                .orarioInizio(LocalTime.of(9, 0)).orarioFine(LocalTime.of(11, 0))
                .data(LocalDate.now()).statoEnum(StatoLezioneEnum.PIANIFICATA).build();
        l.inizializzaStatoPianificata();
        l.avvia();
        assertEquals(StatoLezioneEnum.IN_CORSO, l.getStatoEnum());
        assertDoesNotThrow(l::firma);
    }

    @Test
    @DisplayName("Notifica.builder | costruisce correttamente con campi valorizzati")
    void testNotificaBuilder_Success_OperazioneRiuscita() {
        Utente dest = new Tutor(); dest.setId(1L);
        Notifica n = Notifica.builder()
                .destinatario(dest)
                .tipo(TipoNotifica.VOTO_PUBBLICATO)
                .titolo("Nuovo voto")
                .corpo("8.5 in Java 21")
                .priorita(Priorita.NORMALE)
                .build();
        assertEquals(TipoNotifica.VOTO_PUBBLICATO, n.getTipo());
        assertEquals("Nuovo voto", n.getTitolo());
        assertFalse(n.isLetto());
    }

    @Test
    @DisplayName("Notifica.segnaLetta | imposta letto=true")
    void testNotifica_SegnaLetta_ComportamentoAtteso() {
        Utente dest = new Tutor(); dest.setId(1L);
        Notifica n = Notifica.builder()
                .destinatario(dest).tipo(TipoNotifica.NUOVO_MESSAGGIO).titolo("T").build();
        assertFalse(n.isLetto());
        n.segnaLetta();
        assertTrue(n.isLetto());
    }

    @Test
    @DisplayName("ExportQueue.size | coda appena creata | dimensione pari a zero")
    void testExportQueueSize_CodaAppenaCreata_DimensioneZero() {
        ExportQueue queue = new ExportQueue();
        assertEquals(0, queue.size());
    }

    @Test
    @DisplayName("ExportQueue put e take | due comandi inseriti | estratti in ordine FIFO")
    void testExportQueuePutETake_DueComandi_EstrattIInOrdineFIFO() throws InterruptedException {
        ExportQueue queue = new ExportQueue();
        ExportCommand cmd1 = buildCommand("job1");
        ExportCommand cmd2 = buildCommand("job2");
        queue.put(cmd1);
        queue.put(cmd2);
        assertEquals("job1", queue.take().getJobId());
        assertEquals("job2", queue.take().getJobId());
    }

    // ===== HELPER =====

    private Lezione buildLezione() {
        Lezione l = Lezione.builder()
                .id(1L).argomento("Test")
                .data(LocalDate.now())
                .orarioInizio(LocalTime.of(9, 0))
                .orarioFine(LocalTime.of(11, 0))
                .build();
        l.inizializzaStatoPianificata();
        return l;
    }

    private ExportCommand buildCommand(String jobId) {
        return new ExportCommand() {
            @Override public byte[] execute() { return new byte[0]; }
            @Override public String getJobId() { return jobId; }
        };
    }
}
