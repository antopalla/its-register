package it.its_register.backend.service.impl;

import it.its_register.backend.dto.request.UtenteRequest;
import it.its_register.backend.dto.response.ImportResultResponse;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.exception.ValidationException;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.*;
import it.its_register.backend.service.definition.CredenzialiService;
import it.its_register.backend.service.definition.ImportazioneService;
import it.its_register.backend.service.definition.PasswordGeneratorService;
import it.its_register.backend.service.definition.UsernameGeneratorService;
import it.its_register.backend.util.ExcelUtils;
import it.its_register.backend.util.UtenteGenerator;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.apache.poi.ss.usermodel.*;
import org.springframework.lang.Nullable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import java.time.Instant;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeParseException;
import java.util.AbstractMap;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

/**
 * Implementazione del servizio di importazione massiva di utenti dai template siciliafse1420.
 * Rileva automaticamente il tipo di template dal nome del primo foglio e instrada
 * verso il parser corretto (Personale o Partecipanti).
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class ImportazioneServiceImpl implements ImportazioneService {

    private static final String SHEET_PERSONALE    = "elenco personale";
    private static final String SHEET_PARTECIPANTI = "elenco partecipanti";

    private static final DateTimeFormatter FMT_NASCITA = DateTimeFormatter.ofPattern("dd/MM/yyyy");

    private final UtenteRepository             utenteRepository;
    private final EdizioneRepository           edizioneRepository;
    private final IscrizioneEdizioneRepository iscrizioneRepository;
    private final AziendaRepository            aziendaRepository;
    private final UsernameGeneratorService     usernameGeneratorService;
    private final PasswordGeneratorService     passwordGeneratorService;
    private final CredenzialiService           credenzialiService;
    private final UtenteGenerator utenteGenerator;
    private final ExcelUtils                   excelUtils;

    /**
     * {@inheritDoc}
     * <p>
     * Apre il file XLSX, legge il nome del primo foglio e instrada verso il parser corretto.
     * Il tipo di template determina anche la validazione di edizioneId:
     * obbligatorio per Partecipanti, ignorato per Personale.
     *
     * @param file       il file XLSX (Elenco Personale o Elenco Partecipanti)
     * @param edizioneId ID edizione — obbligatorio per Partecipanti, ignorato per Personale
     * @return riepilogo import con totale, importati, errori e avvertimenti
     * @throws ValidationException se il formato non è riconosciuto o se edizioneId è assente per Partecipanti
     */
    @Override
    @Transactional
    public ImportResultResponse importa(MultipartFile file, @Nullable Long edizioneId) {
        String importId = UUID.randomUUID().toString().substring(0, 8);

        List<ImportResultResponse.ImportErrorDetail>   errori       = new ArrayList<>();
        List<ImportResultResponse.ImportWarningDetail> avvertimenti = new ArrayList<>();
        List<Map.Entry<Utente, String>>                accumulaCredenziali = new ArrayList<>();
        int importati = 0;
        boolean isPersonale = false;
        boolean isPartecipanti = false;

        try (Workbook wb = WorkbookFactory.create(file.getInputStream())) {
            Sheet  sheet     = wb.getSheetAt(0);
            String sheetName = sheet.getSheetName();

            if (sheetName.equalsIgnoreCase(SHEET_PERSONALE)) {
                log.info("Import {}: template Personale rilevato", importId);
                isPersonale = true;
                importati = importaPersonale(sheet, avvertimenti, errori, accumulaCredenziali, importId);

            } else if (sheetName.equalsIgnoreCase(SHEET_PARTECIPANTI)) {
                if (edizioneId == null) {
                    throw new ValidationException("edizioneId obbligatorio per Elenco Partecipanti");
                }
                log.info("Import {}: template Partecipanti rilevato, edizioneId={}", importId, edizioneId);
                isPartecipanti = true;
                importati = importaPartecipanti(sheet, edizioneId, errori, accumulaCredenziali, importId);

            } else {
                throw new ValidationException(
                    "Formato file non riconosciuto: il foglio deve chiamarsi " +
                    "'Elenco Personale' o 'Elenco Partecipanti'"
                );
            }

        } catch (ValidationException e) {
            throw e;
        } catch (java.io.IOException e) {
            throw new RuntimeException("Errore lettura file import XLSX", e);
        }

        log.info("Import {} completato: {} importati, {} errori, {} avvertimenti",
                  importId, importati, errori.size(), avvertimenti.size());

        if (importati > 0) {
            Map<String, List<Map.Entry<Utente, String>>> groupedCredenziali = new HashMap<>();
            for (Map.Entry<Utente, String> entry : accumulaCredenziali) {
                jakarta.persistence.DiscriminatorValue dv =
                    entry.getKey().getClass().getAnnotation(jakarta.persistence.DiscriminatorValue.class);
                String ruoloStr = dv != null ? dv.value() : "admin";
                String cartella = cartellaPerRuolo(ruoloStr);
                groupedCredenziali.computeIfAbsent(cartella, k -> new ArrayList<>()).add(entry);
            }
            credenzialiService.generaZipMassivo(groupedCredenziali, importId);
            log.info("ZIP credenziali generato per job={}", importId);
        } else {
            log.warn("Import {}: nessun utente importato, ZIP non generato", importId);
        }

        int totalRows = importati + errori.size() + avvertimenti.size();
        String zipPath = importati > 0 ? "/api/users/import/zip/" + importId : null;
        return ImportResultResponse.builder()
                .totaleRighe(totalRows)
                .importati(importati)
                .errori(errori)
                .avvertimenti(avvertimenti)
                .zipUrlPersonale(isPersonale ? zipPath : null)
                .zipUrlStudenti(isPartecipanti ? zipPath : null)
                .build();
    }

    /**
     * Parser per il template "Elenco Personale".
     * Legge i flag di ruolo dalle colonne 7–9 con priorità sinistra→destra.
     * La colonna 6 (REO) non produce alcun ruolo di sistema.
     * Le righe senza ruolo mappato vengono saltate con log WARN e aggiunta agli avvertimenti.
     *
     * @param sheet               foglio Excel
     * @param avvertimenti        lista in cui aggiungere le righe saltate
     * @param errori              lista in cui aggiungere le righe con errori di parsing
     * @param accumulaCredenziali accumulatore mutabile in cui aggiungere le coppie (Utente, passwordInChiaro) per ogni utente creato con successo
     * @param importId            identificatore della sessione di import per il logging
     * @return numero di utenti importati con successo
     */
    private int importaPersonale(Sheet sheet,
                                  List<ImportResultResponse.ImportWarningDetail> avvertimenti,
                                  List<ImportResultResponse.ImportErrorDetail> errori,
                                  List<Map.Entry<Utente, String>> accumulaCredenziali,
                                  String importId) {
        int importati = 0;
        for (Row row : sheet) {
            if (row.getRowNum() == 0) continue;
            int riga = row.getRowNum() + 1;

            try {
               String cf      = excelUtils.leggiCella(row, 0);
               String cognome = excelUtils.leggiCella(row, 1);
               String nome    = excelUtils.leggiCella(row, 2);

                if (cf == null || cf.isBlank()) {
                    errori.add(new ImportResultResponse.ImportErrorDetail(riga, "cf", "Codice fiscale mancante"));
                    continue;
                }

                Ruolo ruolo = determinaRuolo(row);
                if (ruolo == null) {
                    String ruoloRilevato = "nessuna colonna mappata";
                    log.warn("Import {}: riga {} saltata - ruolo non mappato '{}' ({})",
                              importId, riga, ruoloRilevato, Instant.now());
                    avvertimenti.add(new ImportResultResponse.ImportWarningDetail(
                        riga, ruoloRilevato,
                        "Ruolo non mappato per la riga " + riga +
                        ": nessuna colonna mappata trovata con valore 'SI'"
                    ));
                    continue;
                }

                String username = usernameGeneratorService.genera(nome, cognome);
                String password = passwordGeneratorService.genera();

                UtenteRequest request = UtenteRequest.builder()
                    .nome(nome)
                    .cognome(cognome)
                    .email(username + "@its-register.local")
                    .ruolo(ruolo)
                    .cf(cf.toUpperCase())
                    .build();

                Utente utente = utenteGenerator.costruisci(request, username, password);
                utenteRepository.save(utente);
                importati++;
                accumulaCredenziali.add(new AbstractMap.SimpleEntry<>(utente, password));

            } catch (Exception e) {
                errori.add(new ImportResultResponse.ImportErrorDetail(
                    riga, "generico", e.getMessage()));
            }
        }
        return importati;
    }

    /**
     * Parser per il template "Elenco Partecipanti".
     * Legge il CF, i dati anagrafici, la data di nascita (colonna 3) e l'anno di corso (colonna 11).
     * Ogni studente viene iscritto all'edizione specificata.
     *
     * @param sheet               foglio Excel
     * @param edizioneId          ID dell'edizione a cui iscrivere gli studenti (non null)
     * @param errori              lista in cui aggiungere le righe con errori di parsing
     * @param accumulaCredenziali accumulatore mutabile in cui aggiungere le coppie (Utente, passwordInChiaro) per ogni utente creato con successo
     * @param importId            identificatore della sessione di import per il logging
     * @return numero di studenti importati con successo
     */
    private int importaPartecipanti(Sheet sheet, Long edizioneId,
                                     List<ImportResultResponse.ImportErrorDetail> errori,
                                     List<Map.Entry<Utente, String>> accumulaCredenziali,
                                     String importId) {
        Edizione edizione = edizioneRepository.findById(edizioneId)
            .orElseThrow(() -> new ResourceNotFoundException("Edizione", edizioneId));

        int importati = 0;
        for (Row row : sheet) {
            if (row.getRowNum() == 0) continue;
            int riga = row.getRowNum() + 1;

            try {
                String    cf          = excelUtils.leggiCella(row, 0);
                String    cognome     = excelUtils.leggiCella(row, 1);
                String    nome        = excelUtils.leggiCella(row, 2);
                LocalDate dataNascita = parseDataNascita(row, 3);
                int       annoCorso   = parseAnnoCorso(row, 11);

                if (cf == null || cf.isBlank()) {
                    errori.add(new ImportResultResponse.ImportErrorDetail(riga, "cf", "Codice fiscale mancante"));
                    continue;
                }

                String username = usernameGeneratorService.genera(nome, cognome);
                String password = passwordGeneratorService.genera();

                UtenteRequest request = UtenteRequest.builder()
                    .nome(nome)
                    .cognome(cognome)
                    .email(username + "@its-register.local")
                    .ruolo(Ruolo.STUDENTE)
                    .cf(cf.toUpperCase())
                    .dataNascita(dataNascita)
                    .annoCorso(annoCorso)
                    .build();

                Studente studente = (Studente) utenteGenerator.costruisci(request, username, password);
                utenteRepository.save(studente);

                IscrizioneEdizione iscrizione = IscrizioneEdizione.builder()
                    .studente(studente)
                    .edizione(edizione)
                    .stato(StatoIscrizione.ATTIVA)
                    .dataIscrizione(LocalDate.now())
                    .build();
                iscrizioneRepository.save(iscrizione);

                importati++;
                accumulaCredenziali.add(new AbstractMap.SimpleEntry<>(studente, password));
            } catch (Exception e) {
                errori.add(new ImportResultResponse.ImportErrorDetail(
                    riga, "generico", e.getMessage()));
            }
        }
        return importati;
    }

    /**
     * Determina il ruolo dal template Personale leggendo i flag nelle colonne 7–9.
     * Priorità sinistra→destra: col 7 (Amministrazione→ADMIN),
     * col 8 (Tutor→TUTOR), col 9 (Docente→DOCENTE).
     * <p>
     * La colonna 6 (REO) non è mappata ad alcun ruolo di sistema — le righe
     * con solo REO=SI vengono saltate con avvertimento.
     * </p>
     *
     * @param row la riga Excel da esaminare
     * @return il ruolo mappato, o {@code null} se nessuna colonna contiene 'SI'
     */
    private Ruolo determinaRuolo(Row row) {
        if ("SI".equalsIgnoreCase(excelUtils.leggiCella(row, 7))) return Ruolo.ADMIN;
        if ("SI".equalsIgnoreCase(excelUtils.leggiCella(row, 8))) return Ruolo.TUTOR;
        if ("SI".equalsIgnoreCase(excelUtils.leggiCella(row, 9))) return Ruolo.DOCENTE;
        return null;
    }

    /**
     * Legge l'anno di corso dalla colonna specificata.
     * Gestisce celle di tipo STRING e NUMERIC. Ritorna 1 come default se la cella
     * è assente, vuota o contiene un valore non riconoscibile.
     *
     * @param row la riga Excel
     * @param col indice colonna (0-based)
     * @return l'anno di corso (1 o 2), defaulting a 1
     */
    private int parseAnnoCorso(Row row, int col) {
        String val = excelUtils.leggiCella(row, col);
        if (val == null || val.isBlank()) return 1;
        try {
            int anno = Integer.parseInt(val.trim());
            return (anno == 2) ? 2 : 1;
        } catch (NumberFormatException e) {
            return 1;
        }
    }

    /**
     * Legge la data di nascita dalla colonna specificata.
     * Gestisce celle di tipo STRING (formato dd/MM/yyyy) e NUMERIC (Excel date serial).
     *
     * @param row la riga Excel
     * @param col indice colonna (0-based)
     * @return la data parsata, o {@code null} se la cella è vuota o il formato non è riconoscibile
     */
    private LocalDate parseDataNascita(Row row, int col) {
        Cell cell = row.getCell(col);
        if (cell == null) return null;

        return switch (cell.getCellType()) {
            case STRING -> {
                String val = cell.getStringCellValue().trim();
                if (val.isBlank()) yield null;
                try {
                    yield LocalDate.parse(val, FMT_NASCITA);
                } catch (DateTimeParseException e) {
                    yield null;
                }
            }
            case NUMERIC -> {
                if (DateUtil.isCellDateFormatted(cell)) {
                    yield cell.getLocalDateTimeCellValue().toLocalDate();
                }
                yield null;
            }
            default -> null;
        };
    }

    /**
     * Restituisce il nome della cartella italiana plurale da usare come chiave nella mappa per {@code generaZipMassivo()}.
     * Il parametro corrisponde al valore del discriminatore JPA (es. "STUDENTE", "DOCENTE").
     *
     * @param ruoloDiscriminator il valore stringa del discriminatore (@DiscriminatorValue)
     * @return il nome della sottocartella (es. "studenti", "docenti")
     */
    private static String cartellaPerRuolo(String ruoloDiscriminator) {
        return switch (ruoloDiscriminator.toUpperCase()) {
            case "STUDENTE" -> "studenti";
            case "DOCENTE"  -> "docenti";
            case "TUTOR"    -> "tutor";
            case "TUTOR_AZ" -> "tutor_az";
            case "ADMIN"    -> "admin";
            default         -> ruoloDiscriminator.toLowerCase();
        };
    }
}
