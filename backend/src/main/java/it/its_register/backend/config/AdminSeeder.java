package it.its_register.backend.config;

import it.its_register.backend.model.Utente;
import it.its_register.backend.repository.UtenteRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.boot.ApplicationArguments;
import org.springframework.boot.ApplicationRunner;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

/**
 * Crea l'utente ADMIN iniziale al primo avvio se il database è vuoto.
 * <p>
 * Eseguito una sola volta dopo che il contesto Spring è completamente inizializzato.
 * Se esiste già almeno un utente nel DB, non fa nulla — è idempotente e sicuro
 * su restart e ambienti multi-istanza.
 * </p>
 * <p>
 * Credenziali configurabili via variabili d'ambiente (valori di default solo per sviluppo):
 * <ul>
 *   <li>{@code ADMIN_USERNAME} — default: {@code admin}</li>
 *   <li>{@code ADMIN_PASSWORD} — default: {@code Admin1234!} — <strong>cambiare in produzione</strong></li>
 *   <li>{@code ADMIN_EMAIL}    — default: {@code admin@its-register.it}</li>
 * </ul>
 * </p>
 * <p>
 * Al primo login il flag {@code passwordDaModificare=true} forza il cambio password obbligatorio,
 * quindi anche se il default rimane esposto per errore, l'admin è costretto a sostituirla
 * prima di poter usare qualsiasi altra funzionalità.
 * </p>
 * <p>
 * Non attivo quando {@code app.seed.demo=true}: in quel caso il {@link DemoSeeder} crea
 * già un proprio utente admin, quindi attivare entrambi causerebbe una race condition
 * non deterministica all'avvio.
 * </p>
 */
@Slf4j
@Component
@RequiredArgsConstructor
@ConditionalOnProperty(name = "app.seed.demo", havingValue = "false", matchIfMissing = true)
public class AdminSeeder implements ApplicationRunner {

    private final UtenteRepository utenteRepository;
    private final PasswordEncoder  passwordEncoder;

    @Value("${app.admin.username:admin}")
    private String adminUsername;

    @Value("${app.admin.password:Admin1234!}")
    private String adminPassword;

    @Value("${app.admin.email:admin@its-register.it}")
    private String adminEmail;

    @Value("${app.admin.nome:Admin}")
    private String adminNome;

    @Value("${app.admin.cognome:ITS}")
    private String adminCognome;

    @Override
    @Transactional
    public void run(ApplicationArguments args) {
        if (utenteRepository.count() > 0) {
            // Database già popolato — nessuna azione necessaria
            return;
        }

        log.info("Database vuoto — creazione utente ADMIN iniziale: username='{}'", adminUsername);

        Utente admin = new Utente();
        admin.setUsername(adminUsername);
        admin.setEmail(adminEmail);
        admin.setNome(adminNome);
        admin.setCognome(adminCognome);
        admin.setPasswordHash(passwordEncoder.encode(adminPassword));
        admin.setAttivo(true);
        // Forza il cambio password obbligatorio al primo accesso
        admin.setPasswordDaModificare(true);

        utenteRepository.save(admin);

        log.warn("====================================================");
        log.warn("  ADMIN INIZIALE CREATO");
        log.warn("  Username : {}", adminUsername);
        log.warn("  Email    : {}", adminEmail);
        log.warn("  Password : configurata via APP_ADMIN_PASSWORD");
        log.warn("  ATTENZIONE: cambiare la password al primo accesso!");
        log.warn("====================================================");
    }
}
