package it.its_register.backend.mapper;

import it.its_register.backend.model.TipoNotifica;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNull;

class NotificaMapperTest {

    private final NotificaMapper mapper = new NotificaMapperImpl();

    @Test
    @DisplayName("tipoToLabel | tutti i tipi mappati")
    void testTipoToLabel_TipoNotifica_LabelItaliana() {
        assertEquals("Nuova circolare", mapper.tipoToLabel(TipoNotifica.NUOVA_CIRCOLARE));
        assertEquals("Voto pubblicato", mapper.tipoToLabel(TipoNotifica.VOTO_PUBBLICATO));
        assertEquals("Diario validato", mapper.tipoToLabel(TipoNotifica.DIARIO_VALIDATO));
        assertEquals("Assenza registrata", mapper.tipoToLabel(TipoNotifica.ASSENZA_REGISTRATA));
        assertEquals("Soglia assenze superata", mapper.tipoToLabel(TipoNotifica.SOGLIA_ASSENZE_SUPERATA));
        assertEquals("Lezione imminente", mapper.tipoToLabel(TipoNotifica.LEZIONE_IMMINENTE));
        assertEquals("Diario da compilare", mapper.tipoToLabel(TipoNotifica.DIARIO_DA_COMPILARE));
        assertEquals("Richiesta reset password", mapper.tipoToLabel(TipoNotifica.RESET_PASSWORD_RICHIESTO));
        assertEquals("Nuovo messaggio", mapper.tipoToLabel(TipoNotifica.NUOVO_MESSAGGIO));
        assertNull(mapper.tipoToLabel(null));
    }
}
