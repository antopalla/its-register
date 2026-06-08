package it.its_register.backend.scheduler;

import it.its_register.backend.BaseSpringBootTest;
import it.its_register.backend.model.TipoNotifica;
import it.its_register.backend.repository.NotificaRepository;
import it.its_register.backend.service.definition.NotificaService;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Verifica che lo scheduler LezionImminente non invii notifiche duplicate
 * usando il flag notificaInviata sull'entity Lezione.
 */
class LezionImminenteSchedulerTest extends BaseSpringBootTest {

    @Autowired NotificaService    notificaService;
    @Autowired NotificaRepository notificaRepository;

    @Test
    @DisplayName("notificaLezioniImminenti | stessa lezione imminente | non crea notifiche duplicate")
    void testNotificaLezioniImminenti_StessaLezioneImminente_NonCreaNotificheDuplicate() {
        // call — prima esecuzione
        notificaService.notificaLezioniImminenti();

        long dopo1 = notificaRepository.countByTipo(TipoNotifica.LEZIONE_IMMINENTE);

        // call — seconda esecuzione
        notificaService.notificaLezioniImminenti();

        long dopo2 = notificaRepository.countByTipo(TipoNotifica.LEZIONE_IMMINENTE);

        // assert — il flag notificaInviata previene i duplicati
        assertEquals(dopo1, dopo2,
                "La seconda esecuzione non deve creare notifiche duplicate per le stesse lezioni");
    }
}
