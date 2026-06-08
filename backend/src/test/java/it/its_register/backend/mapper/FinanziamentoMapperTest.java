package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.FinanziamentoResponse;
import it.its_register.backend.model.EnteFinanziamento;
import it.its_register.backend.model.Finanziamento;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

class FinanziamentoMapperTest {

    private final FinanziamentoMapper mapper = new FinanziamentoMapperImpl();

    @Test
    @DisplayName("toDto | null restituisce null")
    void testToDto_Null_RestitoisceNull() {
        assertNull(mapper.toDto(null));
    }

    @Test
    @DisplayName("toDto | ente mappato come stringa")
    void testToDto_EntitaValida_CampiMappatiCorrettamente() {
        Finanziamento finanziamento = Finanziamento.builder()
                .id(1L)
                .codiceBando("FSE-2024")
                .anno(2024)
                .ente(EnteFinanziamento.FSE)
                .build();

        FinanziamentoResponse dto = mapper.toDto(finanziamento);

        assertEquals("FSE-2024", dto.getCodiceBando());
        assertEquals("FSE", dto.getEnte());
    }

    @Test
    @DisplayName("toDtoList | lista vuota restituisce lista vuota")
    void testToDtoList_Empty_ListaVuotaRestituita() {
        assertTrue(mapper.toDtoList(List.of()).isEmpty());
    }
}
