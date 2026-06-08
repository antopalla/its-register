package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.EdizioneResponse;
import it.its_register.backend.model.Edizione;
import it.its_register.backend.model.Finanziamento;
import it.its_register.backend.model.StatoEdizione;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

class EdizioneMapperTest {

    private final EdizioneMapper mapper = new EdizioneMapperImpl();

    @Test
    @DisplayName("toDto | finanziamento flat")
    void testToDto_EntitaValida_CampiMappatiCorrettamente() {
        Finanziamento finanziamento = Finanziamento.builder().id(1L).codiceBando("FSE-001").build();
        Edizione edizione = Edizione.builder()
                .id(1L)
                .nome("C2024")
                .stato(StatoEdizione.ATTIVA)
                .finanziamento(finanziamento)
                .build();

        EdizioneResponse dto = mapper.toDto(edizione);

        assertEquals(1L, dto.getFinanziamentoId());
        assertEquals("FSE-001", dto.getFinanziamentoCodiceBando());
        assertEquals("ATTIVA", dto.getStato());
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
