package it.its_register.backend.mapper;

import it.its_register.backend.model.*;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.time.LocalTime;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

class AssenzaMapperTest {

    private final AssenzaMapper mapper = new AssenzaMapperImpl();

    @Test
    @DisplayName("toDto | oreAssenza calcolate a runtime")
    void testToDto_EntitaValida_CampiMappatiCorrettamente() {
        Studente studente = new Studente();
        studente.setId(1L);
        studente.setNome("A");
        studente.setCognome("B");
        Lezione lezione = Lezione.builder().id(1L).build();
        Assenza assenza = Assenza.builder()
                .id(1L)
                .tipo(TipoAssenza.ASSENZA)
                .orarioInizio(LocalTime.of(9, 0))
                .orarioFine(LocalTime.of(11, 0))
                .studente(studente)
                .lezione(lezione)
                .build();

        var dto = mapper.toDto(assenza);

        assertNotNull(dto.getOreAssenza());
        assertEquals(2.0, dto.getOreAssenza(), 0.01);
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
