package it.its_register.backend.repository;

import it.its_register.backend.model.RefreshToken;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.Optional;

/**
 * Accesso ai dati per i {@link RefreshToken} persistiti per la revoca.
 */
@Repository
public interface RefreshTokenRepository extends JpaRepository<RefreshToken, Long> {

    Optional<RefreshToken> findByToken(String token);

    /** Revoca tutti i token di un utente — usato al logout e al reset password. */
    void deleteByUtenteId(Long utenteId);
}
