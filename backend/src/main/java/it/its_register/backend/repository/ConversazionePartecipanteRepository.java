package it.its_register.backend.repository;

import it.its_register.backend.model.ConversazionePartecipante;
import it.its_register.backend.model.RuoloPartecipante;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.Optional;

/**
 * Accesso ai dati per i {@link ConversazionePartecipante}.
 */
@Repository
public interface ConversazionePartecipanteRepository extends JpaRepository<ConversazionePartecipante, Long> {

    boolean existsByConversazioneIdAndUtenteId(Long conversazioneId, Long utenteId);

    Optional<ConversazionePartecipante> findByConversazioneIdAndUtenteId(
            Long conversazioneId, Long utenteId);

    /**
     * Conta i partecipanti con il ruolo specificato che sono ancora attivi (dataUscita IS NULL)
     * in una conversazione.
     */
    @Query("SELECT COUNT(p) FROM ConversazionePartecipante p WHERE p.conversazione.id = :convId AND p.ruolo = :ruolo AND p.dataUscita IS NULL")
    long countByConversazioneIdAndRuolo(@Param("convId") Long convId, @Param("ruolo") RuoloPartecipante ruolo);
}
