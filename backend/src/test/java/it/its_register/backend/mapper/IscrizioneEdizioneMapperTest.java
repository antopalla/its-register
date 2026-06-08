package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.IscrizioneEdizioneResponse;
import it.its_register.backend.model.*;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.time.LocalDate;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

class IscrizioneEdizioneMapperTest {

    private final IscrizioneEdizioneMapper mapper = new IscrizioneEdizioneMapperImpl();

    @Test
    @DisplayName("toDto | null restituisce null")
    void testToDto_Null_RestitoisceNull() {
        assertNull(mapper.toDto(null));
    }

    @Test
    @DisplayName("toDto | campi flat studente ed edizione")
    void testToDto_EntitaValida_CampiMappatiCorrettamente() {
        Studente studente = new Studente();
        studente.setId(1L);
        studente.setNome("Mario");
        studente.setCognome("Rossi");
        Edizione edizione = Edizione.builder().id(2L).nome("Corso 2024").build();
        IscrizioneEdizione iscrizione = IscrizioneEdizione.builder()
                .id(10L)
                .studente(studente)
                .edizione(edizione)
                .stato(StatoIscrizione.ATTIVA)
                .dataIscrizione(LocalDate.now())
                .build();

        IscrizioneEdizioneResponse dto = mapper.toDto(iscrizione);

        assertEquals(10L, dto.getId());
        assertEquals(1L, dto.getStudenteId());
        assertEquals("Mario", dto.getStudenteNome());
        assertEquals("Rossi", dto.getStudenteCognome());
        assertEquals(2L, dto.getEdizioneId());
        assertEquals("Corso 2024", dto.getEdizioneNome());
        assertEquals("ATTIVA", dto.getStato());
    }

    @Test
    @DisplayName("toDtoList | lista vuota")
    void testToDtoList_Empty_ListaVuotaRestituita() {
        assertTrue(mapper.toDtoList(List.of()).isEmpty());
    }

    @Test
    @DisplayName("toDtoList | null")
    void testToDtoList_Null_RestitoisceNull() {
        assertNull(mapper.toDtoList(null));
    }
}
