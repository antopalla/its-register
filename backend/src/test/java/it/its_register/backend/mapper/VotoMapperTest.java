package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.VotoResponse;
import it.its_register.backend.model.*;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.time.LocalDate;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

class VotoMapperTest {

    private final VotoMapper mapper = new VotoMapperImpl();

    @Test
    @DisplayName("toDto | moduloNome flat")
    void testToDto_EntitaValida_CampiMappatiCorrettamente() {
        Modulo modulo = Modulo.builder().id(5L).nome("Java").build();
        Studente studente = new Studente();
        studente.setId(1L);
        studente.setNome("A");
        studente.setCognome("B");
        Voto voto = Voto.builder()
                .id(1L)
                .valore(8.0)
                .tipo(TipoVoto.FINALE)
                .studente(studente)
                .modulo(modulo)
                .data(LocalDate.now())
                .build();

        VotoResponse dto = mapper.toDto(voto);

        assertEquals("Java", dto.getModuloNome());
        assertEquals("FINALE", dto.getTipo());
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
