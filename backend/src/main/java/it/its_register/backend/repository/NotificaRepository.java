package it.its_register.backend.repository;

import it.its_register.backend.model.Notifica;
import it.its_register.backend.model.TipoNotifica;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Modifying;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;

/**
 * Accesso ai dati per le {@link Notifica} in-app.
 */
@Repository
public interface NotificaRepository extends JpaRepository<Notifica, Long> {

    /** Lista notifiche di un utente, dalla più recente. */
    List<Notifica> findByDestinatarioIdOrderByDataCreazioneDesc(Long destinatarioId);

    /**
     * Versione paginata per GET /api/notifiche. Default: 20 notifiche, ordinate per dataCreazione DESC.
     *
     * @param destinatarioId l'ID dell'utente destinatario
     * @param pageable       parametri di paginazione
     * @return pagina di notifiche ordinate per dataCreazione DESC
     */
    Page<Notifica> findByDestinatarioIdOrderByDataCreazioneDesc(Long destinatarioId, Pageable pageable);

    /** Conta quante notifiche non lette ha un utente. */
    long countByDestinatarioIdAndLettoFalse(Long destinatarioId);

    long countByTipo(TipoNotifica tipo);

    /**
     * Elimina le notifiche lette create prima del cutoff.
     * Usata dallo scheduler di pulizia notturno.
     * {@code @Modifying} necessario per DELETE.
     *
     * @param cutoff data/ora limite: vengono eliminate le notifiche con dataCreazione prima di questo valore
     */
    @Modifying
    @Transactional
    void deleteByLettoTrueAndDataCreazioneBefore(LocalDateTime cutoff);
}
