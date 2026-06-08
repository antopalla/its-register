package it.its_register.backend.scheduler;

import it.its_register.backend.BaseSpringBootTest;
import it.its_register.backend.model.TipoJobLog;
import it.its_register.backend.model.TipoNotifica;
import it.its_register.backend.repository.JobLogRepository;
import it.its_register.backend.repository.NotificaRepository;
import it.its_register.backend.service.definition.NotificaService;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;

import java.time.LocalDate;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Verifica l'anti-duplicato degli scheduler di notifica via JobLog.
 */
class DiarioDaCompilareSchedulerTest extends BaseSpringBootTest {

    @Autowired NotificaService      notificaService;
    @Autowired NotificaRepository   notificaRepository;
    @Autowired JobLogRepository     jobLogRepository;

    @Test
    @DisplayName("notificaStudentiSenzaDiarioOggi | doppia esecuzione | non crea notifiche duplicate")
    void testNotificaStudentiSenzaDiarioOggi_DoppiaEsecuzione_NonCreaNotificheDuplicate() {
        // call — prima esecuzione
        notificaService.notificaStudentiSenzaDiarioOggi();

        long conteggioDopoUna = notificaRepository.countByTipo(TipoNotifica.DIARIO_DA_COMPILARE);

        // call — seconda esecuzione (il JobLog deve bloccarla)
        notificaService.notificaStudentiSenzaDiarioOggi();

        long conteggioDopodue = notificaRepository.countByTipo(TipoNotifica.DIARIO_DA_COMPILARE);

        // assert — il conteggio non deve cambiare dopo la seconda esecuzione
        assertEquals(conteggioDopoUna, conteggioDopodue,
                "La seconda esecuzione non deve creare notifiche duplicate");

        assertTrue(jobLogRepository.existsByTipoJobAndDataEsecuzione(
                TipoJobLog.DIARIO_DA_COMPILARE, LocalDate.now()));
    }

    @Test
    @DisplayName("verificaSogliaAssenze | doppia esecuzione | non crea notifiche soglia duplicate")
    void testVerificaSogliaAssenze_DoppiaEsecuzione_NonCreaNotificheSogliaDuplicate() {
        // call — prima esecuzione
        notificaService.verificaSogliaAssenze(20.0);

        long dopo1 = notificaRepository.countByTipo(TipoNotifica.SOGLIA_ASSENZE_SUPERATA);

        // call — seconda esecuzione
        notificaService.verificaSogliaAssenze(20.0);

        long dopo2 = notificaRepository.countByTipo(TipoNotifica.SOGLIA_ASSENZE_SUPERATA);

        // assert
        assertEquals(dopo1, dopo2, "La seconda esecuzione non deve creare nuove notifiche soglia");
        assertTrue(jobLogRepository.existsByTipoJobAndDataEsecuzione(
                TipoJobLog.SOGLIA_ASSENZE_SUPERATA, LocalDate.now()));
    }
}
