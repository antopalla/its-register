package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.DocumentoResponse;
import it.its_register.backend.model.Documento;
import it.its_register.backend.model.Lezione;
import it.its_register.backend.model.StatoDocumento;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

class DocumentoMapperTest {

    private final DocumentoMapper mapper = new DocumentoMapperImpl();

    @Test
    @DisplayName("toDto | lezioneId e moduloId flat")
    void testToDto_EntitaValida_CampiMappatiCorrettamente() {
        Lezione lezione = Lezione.builder().id(3L).build();
        Documento documento = Documento.builder()
                .id(1L)
                .nome("doc.pdf")
                .stato(StatoDocumento.DISPONIBILE)
                .lezione(lezione)
                .build();

        DocumentoResponse dto = mapper.toDto(documento);

        assertEquals(3L, dto.getLezioneId());
        assertNull(dto.getModuloId());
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
