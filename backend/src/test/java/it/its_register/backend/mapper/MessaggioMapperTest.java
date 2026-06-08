package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.MessageResponse;
import it.its_register.backend.model.Conversazione;
import it.its_register.backend.model.Messaggio;
import it.its_register.backend.model.Tutor;
import it.its_register.backend.model.Utente;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

class MessaggioMapperTest {

    private final MessaggioMapper mapper = new MessaggioMapperImpl();

    @Test
    @DisplayName("toDto | mittente flat")
    void testToDto_EntitaValida_CampiMappatiCorrettamente() {
        Utente mittente = new Tutor();
        mittente.setId(2L);
        mittente.setUsername("m_test");
        Conversazione conversazione = Conversazione.builder().id(5L).build();
        Messaggio messaggio = Messaggio.builder()
                .id(1L)
                .testo("Ciao")
                .conversazione(conversazione)
                .mittente(mittente)
                .build();

        MessageResponse dto = mapper.toDto(messaggio);

        assertEquals(5L, dto.conversazioneId());
        assertEquals(2L, dto.mittenteId());
        assertEquals("m_test", dto.mittenteUsername());
    }

    @Test
    @DisplayName("toDtoList | null input restituisce null")
    void testToDtoList_Null_RestitoisceNull() {
        assertNull(mapper.toDtoList(null));
    }

    @Test
    @DisplayName("toDtoList | lista vuota restituisce lista vuota")
    void testToDtoList_Empty_ListaVuotaRestituita() {
        assertTrue(mapper.toDtoList(List.of()).isEmpty());
    }
}
