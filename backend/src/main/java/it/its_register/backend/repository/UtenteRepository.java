package it.its_register.backend.repository;

import it.its_register.backend.model.Utente;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

/**
 * Accesso ai dati per la gerarchia {@link Utente} (SINGLE_TABLE).
 * Le query su questa interfaccia toccano la tabella utente per tutti i ruoli.
 */
@Repository
public interface UtenteRepository extends JpaRepository<Utente, Long> {

    Optional<Utente> findByUsername(String username);

    Optional<Utente> findByEmail(String email);

    /**
     * Conta gli utenti il cui username inizia con {@code nomeNormalizzato}
     * e termina con {@code .cognomeNormalizzato}.
     * Usato da UsernameGeneratorService per gestire gli omonimi
     * (es. "antonio%.palladino" trova antonio.palladino, antonio1.palladino, ...).
     */
    long countByUsernameLike(String pattern);

    /**
     * Restituisce tutti gli utenti attivi (non soft-deleted).
     * Utile per le query di broadcast delle circolari di tipo TUTTI.
     */
    java.util.List<Utente> findByAttivoTrue();

    /**
     * Versione paginata per GET /api/users. Ordinamento di default per cognome.
     *
     * @param pageable parametri di paginazione e ordinamento
     * @return pagina di utenti attivi
     */
    org.springframework.data.domain.Page<Utente> findByAttivoTrue(org.springframework.data.domain.Pageable pageable);

    /** Trova tutti gli utenti attivi con un determinato ruolo (discriminatore). */
    @org.springframework.data.jpa.repository.Query(
            "SELECT u FROM Utente u WHERE u.attivo = true AND TYPE(u) = :tipo")
    <T extends Utente> java.util.List<T> findAttiviByTipo(
            @org.springframework.data.repository.query.Param("tipo") Class<T> tipo);

    /**
     * Restituisce i tutor aziendali associati a una specifica azienda.
     *
     * @param aziendaId l'ID dell'azienda
     * @return lista di TutorAziendale con azienda corrispondente
     */
    @org.springframework.data.jpa.repository.Query(
        "SELECT u FROM TutorAziendale u WHERE u.azienda.id = :aziendaId AND u.attivo = true"
    )
    java.util.List<it.its_register.backend.model.TutorAziendale> findTutorAziendaliByAziendaId(
        @org.springframework.data.repository.query.Param("aziendaId") Long aziendaId);
}
