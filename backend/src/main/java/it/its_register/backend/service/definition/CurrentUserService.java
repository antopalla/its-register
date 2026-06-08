package it.its_register.backend.service.definition;

import it.its_register.backend.model.Utente;

/**
 * Servizio per accedere all'utente autenticato nella request corrente.
 * <p>
 * Isola i service da SecurityContextHolder — così nei test basta
 * mockare CurrentUserService senza configurare il contesto di sicurezza.
 * </p>
 */
public interface CurrentUserService {

    /**
     * Restituisce l'entity completa dell'utente autenticato (hit DB).
     *
     * @return l'utente corrente
     * @throws it.its_register.backend.exception.AuthenticationException se nessun utente è autenticato
     */
    Utente getCurrentUser();

    /**
     * Restituisce l'ID dell'utente autenticato senza hit DB (dai claim JWT).
     *
     * @return l'ID dell'utente corrente
     */
    Long getCurrentUserId();

    /**
     * Restituisce il ruolo dell'utente autenticato senza hit DB (dai claim JWT).
     *
     * @return il ruolo come stringa (es. "ADMIN", "TUTOR")
     */
    String getCurrentUserRole();

    /**
     * Restituisce un proxy JPA dell'utente corrente senza hit DB.
     * Da usare solo per impostare FK — non per leggere campi.
     *
     * @return il proxy Hibernate dell'utente corrente
     */
    Utente getCurrentUserReference();
}
