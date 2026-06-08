package it.its_register.backend.repository;

import it.its_register.backend.model.Circolare;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;

/**
 * Accesso ai dati per le {@link Circolare}.
 */
@Repository
public interface CircolareRepository extends JpaRepository<Circolare, Long> {

    List<Circolare> findByEdizioneIdOrderByDataPubblicazioneDesc(Long edizioneId);

    /**
     * Restituisce le circolari visibili a un utente specifico:
     * quelle indirizzate direttamente a lui, alla sua edizione,
     * al suo ruolo, o a tutti.
     */
    @Query("SELECT DISTINCT c FROM Circolare c JOIN c.destinatari d " +
           "WHERE d.tipo = it.its_register.backend.model.TipoDestinatario.TUTTI " +
           "OR (d.tipo = it.its_register.backend.model.TipoDestinatario.UTENTE AND d.utente.id = :utenteId) " +
           "OR (d.tipo = it.its_register.backend.model.TipoDestinatario.RUOLO AND d.ruolo = :ruolo) " +
           "OR (d.tipo = it.its_register.backend.model.TipoDestinatario.EDIZIONE AND d.edizione.id = :edizioneId) " +
           "ORDER BY c.dataPubblicazione DESC")
    List<Circolare> findVisibiliPerUtente(
            @Param("utenteId") Long utenteId,
            @Param("ruolo") String ruolo,
            @Param("edizioneId") Long edizioneId);
}
