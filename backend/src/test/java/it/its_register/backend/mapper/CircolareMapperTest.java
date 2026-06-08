package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.CircolareResponse;
import it.its_register.backend.model.Circolare;
import it.its_register.backend.model.Priorita;
import it.its_register.backend.model.Tutor;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

class CircolareMapperTest {

    private final CircolareMapper mapper = new CircolareMapperImpl();

    @Test
    @DisplayName("toDto | autoreUsername flat")
    void testToDto_EntitaValida_CampiMappatiCorrettamente() {
        Tutor autore = new Tutor();
        autore.setId(1L);
        autore.setUsername("t_test");
        autore.setNome("Tutor");
        autore.setCognome("Test");
        Circolare circolare = Circolare.builder()
                .id(1L)
                .titolo("Circ")
                .priorita(Priorita.NORMALE)
                .autore(autore)
                .build();

        CircolareResponse dto = mapper.toDto(circolare);

        assertEquals("t_test", dto.getAutoreUsername());
        assertEquals("Tutor", dto.getAutoreNome());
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
