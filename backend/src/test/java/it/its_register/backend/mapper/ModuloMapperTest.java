package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.ModuloResponse;
import it.its_register.backend.model.Modulo;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

class ModuloMapperTest {

    private final ModuloMapper mapper = new ModuloMapperImpl();

    @Test
    @DisplayName("toDto | campi base mappati")
    void testToDto_EntitaValida_CampiMappatiCorrettamente() {
        Modulo modulo = Modulo.builder().id(1L).nome("Java 21").oreTotali(40).build();

        ModuloResponse dto = mapper.toDto(modulo);

        assertEquals("Java 21", dto.getNome());
        assertEquals(40, dto.getOreTotali());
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
