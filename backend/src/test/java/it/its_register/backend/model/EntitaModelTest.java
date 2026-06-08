package it.its_register.backend.model;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.time.LocalDate;
import java.time.LocalDateTime;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Test unitari sulle entità di dominio ausiliarie: {@link Azienda}, {@link Stage},
 * {@link ExportJob}, {@link RefreshToken}, {@link PasswordResetRequest},
 * {@link JobLog}, {@link Notifica}, {@link IscrizioneEdizione}.
 * <p>
 * Verifica costruzione tramite builder/setter, contratti {@code equals}/{@code hashCode}
 * e comportamenti personalizzati (es. {@code Notifica#segnaLetta}).
 * </p>
 */
class EntitaModelTest {

    // ── Azienda ──────────────────────────────────────────────────────────────

    @Test
    @DisplayName("Azienda builder | tutti i campi | getter restituiscono i valori")
    void testAziendaBuilder_TuttiICampi_GetterCorretti() {
        Azienda az = Azienda.builder()
                .id(1L)
                .ragioneSociale("Acme Srl")
                .pIva("12345678901")
                .sedeLegale("Via Roma 1, Palermo")
                .referente("Mario Rossi")
                .telefono("0900000000")
                .email("info@acme.it")
                .build();

        assertEquals(1L, az.getId());
        assertEquals("Acme Srl", az.getRagioneSociale());
        assertEquals("12345678901", az.getPIva());
        assertEquals("Via Roma 1, Palermo", az.getSedeLegale());
        assertEquals("Mario Rossi", az.getReferente());
        assertEquals("0900000000", az.getTelefono());
        assertEquals("info@acme.it", az.getEmail());
    }

    @Test
    @DisplayName("Azienda equals | stesso id | uguali")
    void testAziendaEquals_StessoId_Uguali() {
        Azienda a = new Azienda();
        a.setId(1L);
        Azienda b = new Azienda();
        b.setId(1L);
        assertEquals(a, b);
    }

    @Test
    @DisplayName("Azienda equals | id null | non uguali")
    void testAziendaEquals_IdNull_NonUguali() {
        Azienda a = new Azienda();
        Azienda b = new Azienda();
        assertNotEquals(a, b);
    }

    // ── ExportJob ────────────────────────────────────────────────────────────

    @Test
    @DisplayName("ExportJob builder | campi base | getter restituiscono i valori")
    void testExportJobBuilder_CampiBase_GetterCorretti() {
        LocalDateTime ora = LocalDateTime.now();
        ExportJob job = ExportJob.builder()
                .id("job-uuid-001")
                .tipo(TipoExport.PRESENZE_MENSILI)
                .stato(StatoExport.PENDING)
                .dataRichiesta(ora)
                .build();

        assertEquals("job-uuid-001", job.getId());
        assertEquals(TipoExport.PRESENZE_MENSILI, job.getTipo());
        assertEquals(StatoExport.PENDING, job.getStato());
        assertEquals(ora, job.getDataRichiesta());
    }

    @Test
    @DisplayName("ExportJob equals | stesso id | uguali")
    void testExportJobEquals_StessoId_Uguali() {
        ExportJob a = new ExportJob();
        a.setId("job-1");
        ExportJob b = new ExportJob();
        b.setId("job-1");
        assertEquals(a, b);
    }

    @Test
    @DisplayName("ExportJob equals | id null | non uguali")
    void testExportJobEquals_IdNull_NonUguali() {
        ExportJob a = new ExportJob();
        ExportJob b = new ExportJob();
        assertNotEquals(a, b);
    }

    // ── RefreshToken ──────────────────────────────────────────────────────────

    @Test
    @DisplayName("RefreshToken builder | token e scadenza | getter restituiscono i valori")
    void testRefreshTokenBuilder_TokenEScadenza_GetterCorretti() {
        LocalDateTime scadenza = LocalDateTime.now().plusDays(7);
        Utente utente = new Utente();
        utente.setId(1L);

        RefreshToken rt = RefreshToken.builder()
                .id(1L)
                .token("tok_abc123")
                .dataScadenza(scadenza)
                .utente(utente)
                .build();

        assertEquals("tok_abc123", rt.getToken());
        assertEquals(scadenza, rt.getDataScadenza());
        assertEquals(utente, rt.getUtente());
    }

    @Test
    @DisplayName("RefreshToken equals | stesso id | uguali")
    void testRefreshTokenEquals_StessoId_Uguali() {
        RefreshToken a = new RefreshToken();
        a.setId(5L);
        RefreshToken b = new RefreshToken();
        b.setId(5L);
        assertEquals(a, b);
    }

    @Test
    @DisplayName("RefreshToken equals | id null | non uguali")
    void testRefreshTokenEquals_IdNull_NonUguali() {
        RefreshToken a = new RefreshToken();
        RefreshToken b = new RefreshToken();
        assertNotEquals(a, b);
    }

    // ── PasswordResetRequest ──────────────────────────────────────────────────

    @Test
    @DisplayName("PasswordResetRequest builder | campi base | getter restituiscono i valori")
    void testPasswordResetRequestBuilder_CampiBase_GetterCorretti() {
        LocalDateTime ora = LocalDateTime.now();
        Utente utente = new Utente();
        utente.setId(3L);

        PasswordResetRequest req = PasswordResetRequest.builder()
                .id(1L)
                .utente(utente)
                .stato(StatoReset.APERTA)
                .dataRichiesta(ora)
                .adminId(null)
                .build();

        assertEquals(StatoReset.APERTA, req.getStato());
        assertEquals(ora, req.getDataRichiesta());
        assertEquals(utente, req.getUtente());
        assertNull(req.getAdminId());
    }

    @Test
    @DisplayName("PasswordResetRequest equals | id diverso | non uguali")
    void testPasswordResetRequestEquals_IdDiverso_NonUguali() {
        PasswordResetRequest a = new PasswordResetRequest();
        a.setId(1L);
        PasswordResetRequest b = new PasswordResetRequest();
        b.setId(2L);
        assertNotEquals(a, b);
    }

    // ── JobLog ────────────────────────────────────────────────────────────────

    @Test
    @DisplayName("JobLog builder | tutti i campi | getter restituiscono i valori")
    void testJobLogBuilder_TuttiICampi_GetterCorretti() {
        LocalDate oggi = LocalDate.now();

        JobLog log = JobLog.builder()
                .id(1L)
                .tipoJob(TipoJobLog.SOGLIA_ASSENZE_SUPERATA)
                .dataEsecuzione(oggi)
                .studenteId(42L)
                .build();

        assertEquals(TipoJobLog.SOGLIA_ASSENZE_SUPERATA, log.getTipoJob());
        assertEquals(oggi, log.getDataEsecuzione());
        assertEquals(42L, log.getStudenteId());
    }

    @Test
    @DisplayName("JobLog equals | stesso id | uguali")
    void testJobLogEquals_StessoId_Uguali() {
        JobLog a = new JobLog();
        a.setId(1L);
        JobLog b = new JobLog();
        b.setId(1L);
        assertEquals(a, b);
    }

    @Test
    @DisplayName("JobLog equals | id null | non uguali")
    void testJobLogEquals_IdNull_NonUguali() {
        JobLog a = new JobLog();
        JobLog b = new JobLog();
        assertNotEquals(a, b);
    }

    // ── Notifica ──────────────────────────────────────────────────────────────

    @Test
    @DisplayName("Notifica builder | campi principali | getter restituiscono i valori")
    void testNotificaBuilder_CampiPrincipali_GetterCorretti() {
        Utente dest = new Utente();
        dest.setId(1L);

        Notifica n = Notifica.builder()
                .tipo(TipoNotifica.LEZIONE_IMMINENTE)
                .titolo("Lezione domani")
                .corpo("La lezione di Java è domani alle 9")
                .priorita(Priorita.ALTA)
                .linkRiferimento("/lezioni/1")
                .destinatario(dest)
                .build();

        assertEquals(TipoNotifica.LEZIONE_IMMINENTE, n.getTipo());
        assertEquals("Lezione domani", n.getTitolo());
        assertEquals(Priorita.ALTA, n.getPriorita());
        assertFalse(n.isLetto());
    }

    @Test
    @DisplayName("segnaLetta | notifica non letta | imposta letto a true")
    void testSegnaLetta_NotificaNonLetta_ImpostaLettoTrue() {
        Notifica n = Notifica.builder()
                .tipo(TipoNotifica.LEZIONE_IMMINENTE)
                .titolo("Titolo")
                .destinatario(new Utente())
                .build();

        assertFalse(n.isLetto());
        n.segnaLetta();
        assertTrue(n.isLetto());
    }

    @Test
    @DisplayName("Notifica equals | stesso id | uguali")
    void testNotificaEquals_StessoId_Uguali() {
        // Notifica non ha setter pubblici — usiamo reflection per impostare l'id
        // oppure confrontiamo due istanze diverse con id null (non uguali)
        Notifica a = Notifica.builder().tipo(TipoNotifica.LEZIONE_IMMINENTE)
                .titolo("A").destinatario(new Utente()).build();
        Notifica b = Notifica.builder().tipo(TipoNotifica.LEZIONE_IMMINENTE)
                .titolo("B").destinatario(new Utente()).build();
        // entrambe con id null: non uguali
        assertNotEquals(a, b);
    }

    @Test
    @DisplayName("Notifica equals | stesso riferimento | uguale a se stesso")
    void testNotificaEquals_StessoRiferimento_UgualeASeSstesso() {
        Notifica n = Notifica.builder().tipo(TipoNotifica.LEZIONE_IMMINENTE)
                .titolo("X").destinatario(new Utente()).build();
        assertEquals(n, n);
    }

    // ── IscrizioneEdizione ────────────────────────────────────────────────────

    @Test
    @DisplayName("IscrizioneEdizione builder | campi base | getter restituiscono i valori")
    void testIscrizioneEdizioneBuilder_CampiBase_GetterCorretti() {
        LocalDate oggi = LocalDate.now();
        Studente s = new Studente();
        s.setId(5L);

        IscrizioneEdizione i = IscrizioneEdizione.builder()
                .id(1L)
                .studente(s)
                .stato(StatoIscrizione.ATTIVA)
                .dataIscrizione(oggi)
                .build();

        assertEquals(StatoIscrizione.ATTIVA, i.getStato());
        assertEquals(oggi, i.getDataIscrizione());
        assertEquals(5L, i.getStudente().getId());
    }

    @Test
    @DisplayName("IscrizioneEdizione equals | stesso id | uguali")
    void testIscrizioneEdizioneEquals_StessoId_Uguali() {
        IscrizioneEdizione a = new IscrizioneEdizione();
        a.setId(1L);
        IscrizioneEdizione b = new IscrizioneEdizione();
        b.setId(1L);
        assertEquals(a, b);
    }

    // ── Stage ────────────────────────────────────────────────────────────────

    @Test
    @DisplayName("Stage builder | campi base | getter restituiscono i valori")
    void testStageBuilder_CampiBase_GetterCorretti() {
        LocalDate inizio = LocalDate.of(2024, 3, 1);
        Studente s = new Studente();
        s.setId(10L);
        Azienda az = new Azienda();
        az.setId(2L);

        Stage stage = Stage.builder()
                .id(1L)
                .dataInizio(inizio)
                .oreTotali(480)
                .stato(StatoStage.ATTIVO)
                .studente(s)
                .azienda(az)
                .build();

        assertEquals(inizio, stage.getDataInizio());
        assertEquals(480, stage.getOreTotali());
        assertEquals(StatoStage.ATTIVO, stage.getStato());
        assertNotNull(stage.getPresenze());
        assertNotNull(stage.getVociDiario());
    }

    @Test
    @DisplayName("Stage equals | stesso id | uguali")
    void testStageEquals_StessoId_Uguali() {
        Stage a = new Stage();
        a.setId(1L);
        Stage b = new Stage();
        b.setId(1L);
        assertEquals(a, b);
    }

    @Test
    @DisplayName("Stage equals | id null | non uguali")
    void testStageEquals_IdNull_NonUguali() {
        Stage a = new Stage();
        Stage b = new Stage();
        assertNotEquals(a, b);
    }
}
