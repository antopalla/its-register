package it.its_register.backend.integration;

import it.its_register.backend.BaseSpringBootTest;
import it.its_register.backend.event.SogliaAssenzeSuperataEvent;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.NotificaRepository;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.context.ApplicationEventPublisher;
import org.springframework.test.annotation.Rollback;
import org.springframework.transaction.annotation.Transactional;

import static org.junit.jupiter.api.Assertions.assertEquals;

/**
 * Verifica che il listener transazionale venga eseguito solo dopo il commit.
 */
class TransactionalEventListenerTest extends BaseSpringBootTest {

    @Autowired
    private NotificaRepository notificaRepository;

    @Autowired
    private ApplicationEventPublisher eventPublisher;

    @Test
    @DisplayName("TransactionalEventListener | nessuna notifica se la transazione fa rollback")
    @Transactional
    @Rollback(true)
    void testTransactionalEventListener_SeRollback_NessunaNotificaSalvata() {
        Studente studente = new Studente();
        studente.setId(5L);
        studente.setEmail("s@test.it");
        studente.setAttivo(true);

        Edizione edizione = Edizione.builder()
                .id(1L)
                .nome("ITS 2024")
                .build();

        eventPublisher.publishEvent(
                new SogliaAssenzeSuperataEvent(this, studente, edizione, 30.0));

        long count = notificaRepository.findAll().stream()
                .filter(n -> n.getTipo() == TipoNotifica.SOGLIA_ASSENZE_SUPERATA)
                .count();

        assertEquals(0L, count);
    }
}
