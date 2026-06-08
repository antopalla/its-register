package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.AziendaResponse;
import it.its_register.backend.model.Azienda;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.util.List;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNull;
import static org.junit.jupiter.api.Assertions.assertTrue;

class AziendaMapperTest {

    private final AziendaMapper mapper = new AziendaMapperImpl();

    @Test
    @DisplayName("toDto | pIva mappata correttamente")
    void testToDto_EntitaValida_CampiMappatiCorrettamente() {
        Azienda azienda = Azienda.builder().id(1L).ragioneSociale("Az").pIva("12345678901").build();

        AziendaResponse dto = mapper.toDto(azienda);

        assertEquals("12345678901", dto.getPIva());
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
