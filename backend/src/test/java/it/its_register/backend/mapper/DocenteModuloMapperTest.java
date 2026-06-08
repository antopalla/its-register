package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.DocenteModuloResponse;
import it.its_register.backend.model.Docente;
import it.its_register.backend.model.DocenteModulo;
import it.its_register.backend.model.Edizione;
import it.its_register.backend.model.Modulo;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

class DocenteModuloMapperTest {

    private final DocenteModuloMapper mapper = new DocenteModuloMapperImpl();

    @Test
    @DisplayName("toDto | docente, modulo, edizione flat")
    void testToDto_EntitaValida_CampiMappatiCorrettamente() {
        Docente docente = new Docente();
        docente.setId(1L);
        docente.setNome("D");
        docente.setCognome("T");
        Modulo modulo = Modulo.builder().id(2L).nome("Mod").build();
        Edizione edizione = Edizione.builder().id(3L).nome("Ed").build();
        DocenteModulo docenteModulo = DocenteModulo.builder()
                .id(10L)
                .docente(docente)
                .modulo(modulo)
                .edizione(edizione)
                .oreAssegnate(40)
                .build();

        DocenteModuloResponse dto = mapper.toDto(docenteModulo);

        assertEquals(1L, dto.getDocenteId());
        assertEquals(2L, dto.getModuloId());
        assertEquals(3L, dto.getEdizioneId());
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
