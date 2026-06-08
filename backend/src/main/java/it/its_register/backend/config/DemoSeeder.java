package it.its_register.backend.config;

import it.its_register.backend.model.*;
import it.its_register.backend.repository.*;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.List;

/**
 * Carica un dataset demo completo al primo avvio quando {@code app.seed.demo=true}.
 * <p>
 * Richiede database vuoto: se vengono trovati utenti esistenti, lancia
 * {@link IllegalStateException} e blocca l'avvio — protezione fail-fast contro
 * la duplicazione accidentale dei dati (BE-SEED-03).
 * </p>
 * <p>
 * Tutte le credenziali demo usano la password {@code Password1!} (hash BCrypt precompilato).
 * Usare esclusivamente in ambienti di sviluppo e demo — mai in produzione.
 * </p>
 */
@Slf4j
@Component
@RequiredArgsConstructor
@ConditionalOnProperty(name = "app.seed.demo", havingValue = "true")
public class DemoSeeder implements ApplicationRunner {

    /** Hash BCrypt di "Password1!" — usato per tutti gli utenti demo. */
    private static final String DEMO_PASSWORD_HASH =
            "$2a$10$wxVGNE4yuTZEObaIpmMESuHBQZqYiu1abe5P8xUyoSRFkaoE0gOZq";

    private final UtenteRepository               utenteRepository;
    private final AziendaRepository              aziendaRepository;
    private final FinanziamentoRepository        finanziamentoRepository;
    private final EdizioneRepository             edizioneRepository;
    private final ModuloRepository               moduloRepository;
    private final DocenteModuloRepository        docenteModuloRepository;
    private final IscrizioneEdizioneRepository   iscrizioneEdizioneRepository;
    private final LezioneRepository              lezioneRepository;
    private final AssenzaRepository              assenzaRepository;
    private final VotoRepository                 votoRepository;
    private final StageRepository                stageRepository;
    private final DiarioBordoRepository          diarioBordoRepository;
    private final CircolareRepository            circolareRepository;
    private final CircolareDestinatarioRepository circolareDestinatarioRepository;

    @Override
    @Transactional
    public void run(ApplicationArguments args) {
        long count = utenteRepository.count();
        if (count > 0) {
            throw new IllegalStateException(
                    "Demo seed richiede database vuoto. Trovate [" + count
                    + "] entità. Resettare il database prima di riavviare in modalità demo.");
        }

        log.info("=== Avvio seed dataset demo ===");

        // ----------------------------------------------------------------
        // 1. Utenti
        // ----------------------------------------------------------------

        // Admin demo
        Utente admin = new Utente();
        admin.setUsername("admin_demo");
        admin.setEmail("admin@demo.its");
        admin.setNome("Admin");
        admin.setCognome("Demo");
        admin.setPasswordHash(DEMO_PASSWORD_HASH);
        admin.setAttivo(true);
        admin.setPasswordDaModificare(false);
        admin.setCf("DMEDMN75A15G273X");
        admin.setDataNascita(LocalDate.of(1975, 1, 15));
        admin = utenteRepository.save(admin);

        // Tutor interno demo
        Tutor tutor = new Tutor();
        tutor.setUsername("tutor_demo");
        tutor.setEmail("tutor@demo.its");
        tutor.setNome("Marco");
        tutor.setCognome("Tutor");
        tutor.setPasswordHash(DEMO_PASSWORD_HASH);
        tutor.setAttivo(true);
        tutor.setPasswordDaModificare(false);
        tutor.setCf("TTRMRC82C22G273Y");
        tutor.setDataNascita(LocalDate.of(1982, 3, 22));
        tutor = (Tutor) utenteRepository.save(tutor);

        // Docente demo
        Docente docente = new Docente();
        docente.setUsername("docente_demo");
        docente.setEmail("docente@demo.its");
        docente.setNome("Luca");
        docente.setCognome("Docente");
        docente.setSpecializzazione("Informatica");
        docente.setPasswordHash(DEMO_PASSWORD_HASH);
        docente.setAttivo(true);
        docente.setPasswordDaModificare(false);
        docente.setCf("DCNLCU78E10G273Z");
        docente.setDataNascita(LocalDate.of(1978, 5, 10));
        docente = (Docente) utenteRepository.save(docente);

        // 5 studenti anno 1
        LocalDate[] dateNascitaAnno1 = {
            LocalDate.of(2003, 7,  5),
            LocalDate.of(2003, 9, 18),
            LocalDate.of(2004, 2, 28),
            LocalDate.of(2003, 11, 3),
            LocalDate.of(2004, 4, 12)
        };
        String[] cfAnno1 = {
            "DMESDN03L05G273A",
            "DMESDN03P18G273B",
            "DMESDN04B28G273C",
            "DMESDN03S43G273D",
            "DMESDN04D12G273E"
        };
        List<Studente> studentiAnno1 = new ArrayList<>();
        for (int i = 1; i <= 5; i++) {
            Studente s = new Studente();
            s.setUsername("studente" + i + "_demo");
            s.setEmail("studente" + i + "@demo.its");
            s.setNome("Studente" + i);
            s.setCognome("Demo");
            s.setAnnoCorso(1);
            s.setPasswordHash(DEMO_PASSWORD_HASH);
            s.setAttivo(true);
            s.setPasswordDaModificare(false);
            s.setCf(cfAnno1[i - 1]);
            s.setDataNascita(dateNascitaAnno1[i - 1]);
            studentiAnno1.add((Studente) utenteRepository.save(s));
        }
        Studente studente1 = studentiAnno1.get(0);
        Studente studente2 = studentiAnno1.get(1);

        // 1 studente anno 2 (per lo stage)
        Studente studente6 = new Studente();
        studente6.setUsername("studente6_demo");
        studente6.setEmail("studente6@demo.its");
        studente6.setNome("Studente6");
        studente6.setCognome("Demo");
        studente6.setAnnoCorso(2);
        studente6.setPasswordHash(DEMO_PASSWORD_HASH);
        studente6.setAttivo(true);
        studente6.setPasswordDaModificare(false);
        studente6.setCf("DMESDN02M20G273F");
        studente6.setDataNascita(LocalDate.of(2002, 8, 20));
        studente6 = (Studente) utenteRepository.save(studente6);

        // TutorAziendale (senza azienda per ora — verrà impostata dopo)
        TutorAziendale tutorAz = new TutorAziendale();
        tutorAz.setUsername("tutor_az_demo");
        tutorAz.setEmail("tutor_az@demo.its");
        tutorAz.setNome("Rosa");
        tutorAz.setCognome("TutorAz");
        tutorAz.setPasswordHash(DEMO_PASSWORD_HASH);
        tutorAz.setAttivo(true);
        tutorAz.setPasswordDaModificare(false);
        tutorAz.setCf("TTRRSO88H65G273G");
        tutorAz.setDataNascita(LocalDate.of(1988, 6, 25));
        tutorAz = (TutorAziendale) utenteRepository.save(tutorAz);

        // ----------------------------------------------------------------
        // 2. Azienda + collegamento TutorAziendale
        // ----------------------------------------------------------------

        Azienda azienda = new Azienda();
        azienda.setRagioneSociale("TechCorp Demo Srl");
        azienda.setPIva("98765432109");
        azienda.setSedeLegale("Via Roma 10, Milano");
        azienda = aziendaRepository.save(azienda);

        tutorAz.setAzienda(azienda);
        tutorAz = (TutorAziendale) utenteRepository.save(tutorAz);

        // ----------------------------------------------------------------
        // 3. Finanziamento
        // ----------------------------------------------------------------

        Finanziamento finanziamento = new Finanziamento();
        finanziamento.setCodiceBando("FSE-2025-DEMO");
        finanziamento.setAnno(2025);
        finanziamento.setImporto(new BigDecimal("200000.00"));
        finanziamento.setEnte(EnteFinanziamento.FSE);
        finanziamento.setDescrizione("Finanziamento demo FSE 2025");
        finanziamento = finanziamentoRepository.save(finanziamento);

        // ----------------------------------------------------------------
        // 4. Edizione
        // ----------------------------------------------------------------

        Edizione edizione = new Edizione();
        edizione.setNome("Corso Demo 2025");
        edizione.setAnnoAccademico("2024/2025");
        edizione.setStato(StatoEdizione.ATTIVA);
        edizione.setFinanziamento(finanziamento);
        edizione = edizioneRepository.save(edizione);

        // ----------------------------------------------------------------
        // 5. Moduli
        // ----------------------------------------------------------------

        Modulo moduloWeb = new Modulo();
        moduloWeb.setNome("Sviluppo Web Frontend");
        moduloWeb.setOreTotali(60);
        moduloWeb.setRiutilizzabile(true);
        moduloWeb = moduloRepository.save(moduloWeb);

        Modulo moduloDb = new Modulo();
        moduloDb.setNome("Database e Backend");
        moduloDb.setOreTotali(80);
        moduloDb.setRiutilizzabile(true);
        moduloDb = moduloRepository.save(moduloDb);

        // ----------------------------------------------------------------
        // 6. DocenteModulo
        // ----------------------------------------------------------------

        DocenteModulo dm1 = new DocenteModulo();
        dm1.setDocente(docente);
        dm1.setModulo(moduloWeb);
        dm1.setEdizione(edizione);
        dm1.setOreAssegnate(60);
        docenteModuloRepository.save(dm1);

        DocenteModulo dm2 = new DocenteModulo();
        dm2.setDocente(docente);
        dm2.setModulo(moduloDb);
        dm2.setEdizione(edizione);
        dm2.setOreAssegnate(80);
        docenteModuloRepository.save(dm2);

        // ----------------------------------------------------------------
        // 7. IscrizioneEdizione — tutti e 6 gli studenti
        // ----------------------------------------------------------------

        List<Studente> tuttiStudenti = new ArrayList<>(studentiAnno1);
        tuttiStudenti.add(studente6);

        for (Studente s : tuttiStudenti) {
            IscrizioneEdizione iscrizione = new IscrizioneEdizione();
            iscrizione.setStudente(s);
            iscrizione.setEdizione(edizione);
            iscrizione.setStato(StatoIscrizione.ATTIVA);
            iscrizione.setDataIscrizione(LocalDate.now());
            iscrizioneEdizioneRepository.save(iscrizione);
        }

        // ----------------------------------------------------------------
        // 8. Lezioni (6 COMPLETATE + 4 PIANIFICATE)
        // ----------------------------------------------------------------

        // Lezioni COMPLETATE — alternando i 2 moduli, circa ogni 5 giorni
        Modulo[] moduliAlternati = { moduloWeb, moduloDb, moduloWeb, moduloDb, moduloWeb, moduloDb };
        int[] giorniPassati = { 30, 25, 20, 15, 10, 5 };

        List<Lezione> lezioniCompletate = new ArrayList<>();
        for (int i = 0; i < 6; i++) {
            Lezione lezione = new Lezione();
            lezione.setData(LocalDate.now().minusDays(giorniPassati[i]));
            lezione.setOrarioInizio(LocalTime.of(9, 0));
            lezione.setOrarioFine(LocalTime.of(11, 0));
            lezione.setArgomento("Lezione completata " + (i + 1));
            lezione.setModulo(moduliAlternati[i]);
            lezione.setEdizione(edizione);
            // Inizializza lo stato e porta in COMPLETATA
            lezione.inizializzaStatoPianificata();
            lezione.avvia();
            lezione.firma();
            lezioniCompletate.add(lezioneRepository.save(lezione));
        }

        // Lezioni PIANIFICATE — date future
        int[] giorniFuturi = { 0, 5, 10, 15 };
        Modulo[] moduliFuturi = { moduloWeb, moduloDb, moduloWeb, moduloDb };

        for (int i = 0; i < 4; i++) {
            Lezione lezione = new Lezione();
            lezione.setData(LocalDate.now().plusDays(giorniFuturi[i]));
            lezione.setOrarioInizio(LocalTime.of(9, 0));
            lezione.setOrarioFine(LocalTime.of(11, 0));
            lezione.setArgomento("Lezione pianificata " + (i + 1));
            lezione.setModulo(moduliFuturi[i]);
            lezione.setEdizione(edizione);
            lezione.inizializzaStatoPianificata();
            lezioneRepository.save(lezione);
        }

        // ----------------------------------------------------------------
        // 9. Assenze — 1 assenza di studente1 per le prime 2 lezioni COMPLETATE
        // ----------------------------------------------------------------

        for (int i = 0; i < 2; i++) {
            Assenza assenza = new Assenza();
            assenza.setTipo(TipoAssenza.ASSENZA);
            assenza.setOrarioInizio(LocalTime.of(9, 0));
            assenza.setOrarioFine(LocalTime.of(11, 0));
            assenza.setLezione(lezioniCompletate.get(i));
            assenza.setStudente(studente1);
            assenzaRepository.save(assenza);
        }

        // ----------------------------------------------------------------
        // 10. Voti — 1 voto IN_ITINERE per studente1 e studente2 su moduloWeb
        // ----------------------------------------------------------------

        Voto voto1 = new Voto();
        voto1.setValore(27.0);
        voto1.setTipo(TipoVoto.IN_ITINERE);
        voto1.setData(LocalDate.now().minusDays(10));
        voto1.setStudente(studente1);
        voto1.setModulo(moduloWeb);
        votoRepository.save(voto1);

        Voto voto2 = new Voto();
        voto2.setValore(30.0);
        voto2.setTipo(TipoVoto.IN_ITINERE);
        voto2.setData(LocalDate.now().minusDays(10));
        voto2.setStudente(studente2);
        voto2.setModulo(moduloWeb);
        votoRepository.save(voto2);

        // ----------------------------------------------------------------
        // 11. Stage per studente6 (anno 2)
        // ----------------------------------------------------------------

        Stage stage = new Stage();
        stage.setDataInizio(LocalDate.now().minusDays(60));
        stage.setStato(StatoStage.ATTIVO);
        stage.setStudente(studente6);
        stage.setAzienda(azienda);
        stage.setTutorAziendale(tutorAz);
        stage = stageRepository.save(stage);

        // ----------------------------------------------------------------
        // 12. DiarioBordo — 2 voci per lo stage di studente6
        // ----------------------------------------------------------------

        DiarioBordo diario1 = new DiarioBordo();
        diario1.setData(LocalDate.now().minusDays(5));
        diario1.setAttivita("Sviluppo funzionalità backend");
        diario1.setStato(StatoDiarioBordo.INVIATO);
        diario1.setStage(stage);
        diarioBordoRepository.save(diario1);

        DiarioBordo diario2 = new DiarioBordo();
        diario2.setData(LocalDate.now().minusDays(3));
        diario2.setAttivita("Sviluppo funzionalità backend");
        diario2.setStato(StatoDiarioBordo.VALIDATO);
        diario2.setOsservazioni("Buon lavoro");
        diario2.setStage(stage);
        diarioBordoRepository.save(diario2);

        // ----------------------------------------------------------------
        // 13. Circolari
        // ----------------------------------------------------------------

        Circolare circ1 = new Circolare();
        circ1.setTitolo("Benvenuti al corso demo");
        circ1.setCorpo("Benvenuti al corso demo ITS. Il corso inizierà nelle prossime settimane.");
        circ1.setPriorita(Priorita.NORMALE);
        circ1.setDataPubblicazione(LocalDateTime.now().minusDays(25));
        circ1.setAutore(admin);
        circ1.setEdizione(edizione);
        circ1 = circolareRepository.save(circ1);

        Circolare circ2 = new Circolare();
        circ2.setTitolo("Comunicazione urgente demo");
        circ2.setCorpo("Attenzione: comunicazione di test urgente.");
        circ2.setPriorita(Priorita.ALTA);
        circ2.setDataPubblicazione(LocalDateTime.now().minusDays(5));
        circ2.setAutore(admin);
        circ2.setEdizione(edizione);
        circ2 = circolareRepository.save(circ2);

        // ----------------------------------------------------------------
        // 14. CircolareDestinatario — 1 destinatario TUTTI per ogni circolare
        // ----------------------------------------------------------------

        CircolareDestinatario dest1 = new CircolareDestinatario();
        dest1.setTipo(TipoDestinatario.TUTTI);
        dest1.setCircolare(circ1);
        circolareDestinatarioRepository.save(dest1);

        CircolareDestinatario dest2 = new CircolareDestinatario();
        dest2.setTipo(TipoDestinatario.TUTTI);
        dest2.setCircolare(circ2);
        circolareDestinatarioRepository.save(dest2);

        // ----------------------------------------------------------------
        // Riepilogo
        // ----------------------------------------------------------------

        log.info("==========================================================");
        log.info("  DATASET DEMO CARICATO CON SUCCESSO");
        log.info("  Utenti        : {} (1 admin, 1 tutor, 1 docente, 6 studenti, 1 tutor_az)", utenteRepository.count());
        log.info("  Edizione      : {} — {}", edizione.getNome(), edizione.getAnnoAccademico());
        log.info("  Moduli        : 2 (Sviluppo Web Frontend, Database e Backend)");
        log.info("  Lezioni       : 10 (6 completate, 4 pianificate)");
        log.info("  Assenze       : 2 (studente1_demo)");
        log.info("  Voti          : 2 (studente1_demo 27.0, studente2_demo 30.0)");
        log.info("  Stage         : 1 (studente6_demo @ TechCorp Demo Srl)");
        log.info("  Diario bordo  : 2 voci");
        log.info("  Circolari     : 2");
        log.info("  Password demo : Password1!");
        log.info("==========================================================");
    }
}
