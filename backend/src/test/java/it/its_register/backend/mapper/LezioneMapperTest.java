package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.LezioneResponse;
import it.its_register.backend.model.*;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

class LezioneMapperTest {

    // Istanza diretta — MapStruct genera LezioneMapperImpl durante la compilazione
    private final LezioneMapper mapper = new LezioneMapperImpl();

    @Test
    @DisplayName("toDto | null input restituisce null")
    void testToDto_NullInput_RestitoisceNull() {
        assertNull(mapper.toDto(null));
    }

    @Test
    @DisplayName("toDto | mapping corretto di tutti i campi flat")
    void testToDto_MappingCompleto_ComportamentoAtteso() {
        // setup
        Modulo modulo = Modulo.builder().id(10L).nome("Java 21").oreTotali(40).build();
        Edizione edizione = Edizione.builder().id(20L).nome("Corso 2024").build();
        Lezione lezione = Lezione.builder()
                .id(1L)
                .data(LocalDate.of(2024, 3, 15))
                .orarioInizio(LocalTime.of(9, 0))
                .orarioFine(LocalTime.of(11, 0))
                .argomento("Introduzione")
                .modulo(modulo)
                .edizione(edizione)
                .build();
        lezione.inizializzaStatoPianificata();

        // call
        LezioneResponse dto = mapper.toDto(lezione);

        // assert
        assertNotNull(dto);
        assertEquals(1L, dto.getId());
        assertEquals("Introduzione", dto.getArgomento());
        assertEquals(10L, dto.getModuloId());
        assertEquals("Java 21", dto.getModuloNome());
        assertEquals(40, dto.getModuloOreTotali());
        assertEquals(20L, dto.getEdizioneId());
        assertEquals("Corso 2024", dto.getEdizioneNome());
        assertEquals("PIANIFICATA", dto.getStato());
    }

    @Test
    @DisplayName("toDto | stato IN_CORSO mappato correttamente")
    void testToDto_StatoInCorso_ComportamentoAtteso() {
        // setup
        Lezione lezione = Lezione.builder()
                .id(2L).argomento("Test")
                .modulo(Modulo.builder().id(1L).oreTotali(10).build())
                .edizione(Edizione.builder().id(1L).build())
                .build();
        lezione.inizializzaStatoPianificata();
        lezione.avvia(); // IN_CORSO

        // call + assert
        assertEquals("IN_CORSO", mapper.toDto(lezione).getStato());
    }

    @Test
    @DisplayName("toDtoList | null input restituisce null")
    void testToDtoList_NullInput_RestitoisceNull() {
        assertNull(mapper.toDtoList(null));
    }

    @Test
    @DisplayName("toDtoList | lista vuota restituisce lista vuota")
    void testToDtoList_Empty_ListaVuotaRestituita() {
        assertTrue(mapper.toDtoList(List.of()).isEmpty());
    }
}
