-- ============================================================
-- Seed data per gli integration test di ITS Register
-- Eseguito automaticamente con spring.sql.init.mode=always
-- Il file viene caricato DOPO che Hibernate ha creato le tabelle
-- (spring.jpa.defer-datasource-initialization=true).
-- Tutte le password sono BCrypt di "Password1!"
-- Hash: $2a$10$wxVGNE4yuTZEObaIpmMESuHBQZqYiu1abe5P8xUyoSRFkaoE0gOZq
-- ============================================================

-- Utenti base (SINGLE_TABLE: discriminatore "ruolo")
INSERT INTO utente (ruolo, nome, cognome, email, username, password_hash, attivo, password_da_modificare, data_creazione)
VALUES
    ('ADMIN',    'Admin',    'Test',    'admin@test.it',    'admin_test',    '$2a$10$wxVGNE4yuTZEObaIpmMESuHBQZqYiu1abe5P8xUyoSRFkaoE0gOZq', true, false, NOW()),
    ('TUTOR',    'Tutor',    'Test',    'tutor@test.it',    'tutor_test',    '$2a$10$wxVGNE4yuTZEObaIpmMESuHBQZqYiu1abe5P8xUyoSRFkaoE0gOZq', true, false, NOW()),
    ('TUTOR_AZ', 'TutorAz',  'Test',    'tutor_az@test.it', 'tutor_az_test', '$2a$10$wxVGNE4yuTZEObaIpmMESuHBQZqYiu1abe5P8xUyoSRFkaoE0gOZq', true, false, NOW()),
    ('DOCENTE',  'Docente',  'Test',    'docente@test.it',  'docente_test',  '$2a$10$wxVGNE4yuTZEObaIpmMESuHBQZqYiu1abe5P8xUyoSRFkaoE0gOZq', true, false, NOW()),
    ('STUDENTE', 'Studente', 'Test',    'studente@test.it', 'studente_test', '$2a$10$wxVGNE4yuTZEObaIpmMESuHBQZqYiu1abe5P8xUyoSRFkaoE0gOZq', true, false, NOW()),
    ('STUDENTE', 'Primo',    'Accesso', 'primo@test.it',    'primo_accesso', '$2a$10$wxVGNE4yuTZEObaIpmMESuHBQZqYiu1abe5P8xUyoSRFkaoE0gOZq', true, true,  NOW());

-- Campi specifici Studente (anno_corso obbligatorio per logica assenze)
UPDATE utente SET anno_corso = 1 WHERE username IN ('studente_test', 'primo_accesso');

-- Campi specifici Docente
UPDATE utente SET specializzazione = 'Informatica' WHERE username = 'docente_test';

-- Codice fiscale e data di nascita (valori fittizi ma realistici per il test)
UPDATE utente SET cf = 'TSTDMN80A01G273C', data_nascita = '1980-01-01' WHERE username = 'admin_test';
UPDATE utente SET cf = 'TSTTTR85B15G273E', data_nascita = '1985-02-15' WHERE username = 'tutor_test';
UPDATE utente SET cf = 'TSTTTR90C20G273A', data_nascita = '1990-03-20' WHERE username = 'tutor_az_test';
UPDATE utente SET cf = 'TSTDCN75D25G273B', data_nascita = '1975-04-25' WHERE username = 'docente_test';
UPDATE utente SET cf = 'TSTSTS95E10G273D', data_nascita = '1995-05-10' WHERE username = 'studente_test';
UPDATE utente SET cf = 'CSSPRI00H22G273F', data_nascita = '2000-06-22' WHERE username = 'primo_accesso';

-- Azienda ospitante per il tutor aziendale e lo stage
INSERT INTO azienda (ragione_sociale, p_iva, sede_legale, referente, telefono, email)
VALUES ('Azienda Test Srl', '12345678901', 'Via Test 1, Palermo', 'Mario Rossi', '0916789012', 'info@azienda-test.it');

UPDATE utente SET azienda_id = (SELECT id FROM azienda WHERE p_iva = '12345678901')
WHERE username = 'tutor_az_test';

-- Finanziamento FSE collegato all'edizione
INSERT INTO finanziamento (codice_bando, anno, importo, ente, descrizione)
VALUES ('FSE-2024-001', 2024, 150000.00, 'FSE', 'Finanziamento test FSE 2024');

-- Edizione attiva su cui sono montati i moduli e le lezioni
INSERT INTO edizione (nome, anno_accademico, stato, finanziamento_id)
VALUES ('Corso Test 2024', '2023/2024', 'ATTIVA',
        (SELECT id FROM finanziamento WHERE codice_bando = 'FSE-2024-001'));

-- Modulo didattico associato all'edizione
INSERT INTO modulo (nome, ore_totali, descrizione, riutilizzabile)
VALUES ('Java 21', 40, 'Modulo di sviluppo Java 21', true);

-- Assegnazione del docente al modulo nell'edizione
INSERT INTO docente_modulo (docente_id, modulo_id, edizione_id, ore_assegnate)
VALUES (
    (SELECT id FROM utente WHERE username = 'docente_test'),
    (SELECT id FROM modulo WHERE nome = 'Java 21'),
    (SELECT id FROM edizione WHERE nome = 'Corso Test 2024'),
    40
);

-- Iscrizione dello studente all'edizione (stato ATTIVA per i test di flusso assenza)
INSERT INTO iscrizione_edizione (studente_id, edizione_id, stato, data_iscrizione)
VALUES (
    (SELECT id FROM utente WHERE username = 'studente_test'),
    (SELECT id FROM edizione WHERE nome = 'Corso Test 2024'),
    'ATTIVA',
    CURRENT_DATE
);

-- Lezioni: una pianificata (oggi) e una completata (ieri) per i test di assenza
INSERT INTO lezione (data, orario_inizio, orario_fine, argomento, stato_enum, notifica_inviata, modulo_id, edizione_id)
VALUES (
    CURRENT_DATE,
    '09:00:00',
    '11:00:00',
    'Introduzione a Java 21',
    'PIANIFICATA',
    false,
    (SELECT id FROM modulo WHERE nome = 'Java 21'),
    (SELECT id FROM edizione WHERE nome = 'Corso Test 2024')
);

INSERT INTO lezione (data, orario_inizio, orario_fine, argomento, stato_enum, notifica_inviata, modulo_id, edizione_id)
VALUES (
    CURRENT_DATE - 1,
    '09:00:00',
    '11:00:00',
    'Basi di SQL',
    'COMPLETATA',
    false,
    (SELECT id FROM modulo WHERE nome = 'Java 21'),
    (SELECT id FROM edizione WHERE nome = 'Corso Test 2024')
);

-- Assenza dello studente nella lezione completata (test di flusso registro presenze)
INSERT INTO assenza (tipo, orario_inizio, orario_fine, lezione_id, studente_id)
VALUES (
    'ASSENZA',
    '09:00:00',
    '11:00:00',
    (SELECT id FROM lezione WHERE argomento = 'Basi di SQL'),
    (SELECT id FROM utente WHERE username = 'studente_test')
);

-- Voto in itinere dello studente sul modulo Java 21
INSERT INTO voto (valore, tipo, data, studente_id, modulo_id)
VALUES (
    28.5,
    'IN_ITINERE',
    CURRENT_DATE,
    (SELECT id FROM utente WHERE username = 'studente_test'),
    (SELECT id FROM modulo WHERE nome = 'Java 21')
);

-- Stage attivo dello studente presso l'azienda test
INSERT INTO stage (data_inizio, stato, studente_id, azienda_id, tutor_aziendale_id)
VALUES (
    CURRENT_DATE - 30,
    'ATTIVO',
    (SELECT id FROM utente WHERE username = 'studente_test'),
    (SELECT id FROM azienda WHERE p_iva = '12345678901'),
    (SELECT id FROM utente WHERE username = 'tutor_az_test')
);

-- Voce di diario di bordo inviata dallo studente nello stage attivo
INSERT INTO diario_bordo (data, attivita, stato, stage_id)
VALUES (
    CURRENT_DATE - 1,
    'Attività di sviluppo backend con Java 21',
    'INVIATO',
    (SELECT id FROM stage WHERE studente_id = (SELECT id FROM utente WHERE username = 'studente_test'))
);

-- Circolare pubblicata dall'amministratore (test di flusso comunicazioni)
INSERT INTO circolare (titolo, corpo, data_pubblicazione, priorita, autore_id)
VALUES (
    'Circolare di test',
    'Testo circolare di prova per i test di integrazione.',
    NOW(),
    'NORMALE',
    (SELECT id FROM utente WHERE username = 'admin_test')
);

-- Destinatario della circolare: tipo TUTTI (nessuna FK aggiuntiva richiesta)
INSERT INTO circolare_destinatario (tipo, circolare_id)
VALUES (
    'TUTTI',
    (SELECT id FROM circolare WHERE titolo = 'Circolare di test')
);

-- Richiesta di reset password aperta (test di flusso reset)
INSERT INTO password_reset_request (utente_id, stato, data_richiesta)
VALUES (
    (SELECT id FROM utente WHERE username = 'studente_test'),
    'APERTA',
    NOW()
);
