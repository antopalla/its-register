package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.UtenteResponse;
import it.its_register.backend.model.Tutor;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Test unitari per {@link TutorMapper}.
 * <p>
 * Verifica che il ruolo sia impostato al valore fisso "TUTOR" e che i campi
 * non pertinenti al tutor interno (annoCorso, specializzazione, dati azienda)
 * siano {@code null} nel DTO risultante.
 * </p>
 */
class TutorMapperTest {

    private final TutorMapper mapper = new TutorMapperImpl();

    @Test
    @DisplayName("toDto | tutor con campi base | ruolo corretto e campi mappati")
    void testToDto_TutorConCampiBase_RuoloCorrettoECampiMappati() {
        Tutor tutor = new Tutor();
        tutor.setId(1L);
        tutor.setUsername("tutor_luigi");
        tutor.setNome("Luigi");
        tutor.setCognome("Verdi");
        tutor.setEmail("luigi@its.it");
        tutor.setAttivo(true);

        UtenteResponse dto = mapper.toDto(tutor);

        assertNotNull(dto);
        assertEquals(1L, dto.getId());
        assertEquals("tutor_luigi", dto.getUsername());
        assertEquals("Luigi", dto.getNome());
        assertEquals("Verdi", dto.getCognome());
        assertEquals("TUTOR", dto.getRuolo());
        assertTrue(dto.isAttivo());
    }

    @Test
    @DisplayName("toDto | campi non pertinenti al tutor | null nei campi studente e azienda")
    void testToDto_CampiNonPertinenti_NullNeiCampiStudenteEAzienda() {
        Tutor tutor = new Tutor();
        tutor.setId(2L);
        tutor.setUsername("t2");

        UtenteResponse dto = mapper.toDto(tutor);

        assertNull(dto.getAnnoCorso());
        assertNull(dto.getSpecializzazione());
        assertNull(dto.getAziendaId());
        assertNull(dto.getAziendaNome());
        assertNull(dto.getOreAssenza());
        assertNull(dto.getDownloadUrl());
    }

    @Test
    @DisplayName("toDto | null input | restituisce null")
    void testToDto_NullInput_RestitoisceNull() {
        assertNull(mapper.toDto(null));
    }

    @Test
    @DisplayName("toDtoList | lista di tutor | tutti con ruolo TUTOR")
    void testToDtoList_ListaDiTutor_TuttiConRuoloTutor() {
        Tutor t1 = new Tutor();
        t1.setId(1L);
        t1.setUsername("t1");
        Tutor t2 = new Tutor();
        t2.setId(2L);
        t2.setUsername("t2");

        List<UtenteResponse> result = mapper.toDtoList(List.of(t1, t2));

        assertEquals(2, result.size());
        assertTrue(result.stream().allMatch(r -> "TUTOR".equals(r.getRuolo())));
    }

    @Test
    @DisplayName("toDtoList | lista vuota | restituisce lista vuota")
    void testToDtoList_ListaVuota_RestitoisceListaVuota() {
        assertTrue(mapper.toDtoList(List.of()).isEmpty());
    }

    @Test
    @DisplayName("toDtoList | null | restituisce null")
    void testToDtoList_Null_RestitoisceNull() {
        assertNull(mapper.toDtoList(null));
    }
}
