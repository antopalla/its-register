package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.UtenteResponse;
import it.its_register.backend.model.Studente;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Test unitari per {@link StudenteMapper}.
 * <p>
 * Verifica che i campi specifici dello studente (annoCorso) siano mappati
 * correttamente e che il ruolo sia impostato al valore fisso "STUDENTE".
 * I campi non pertinenti (specializzazione, aziendaId) devono essere {@code null}.
 * </p>
 */
class StudenteMapperTest {

    private final StudenteMapper mapper = new StudenteMapperImpl();

    @Test
    @DisplayName("toDto | studente anno 1 | anno corso e ruolo corretti")
    void testToDto_StudenteAnnoUno_AnnoCorsoERuoloCorretti() {
        Studente studente = new Studente();
        studente.setId(10L);
        studente.setUsername("studente_mario");
        studente.setNome("Mario");
        studente.setCognome("Bianchi");
        studente.setEmail("mario.bianchi@its.it");
        studente.setAttivo(true);
        studente.setAnnoCorso(1);

        UtenteResponse dto = mapper.toDto(studente);

        assertNotNull(dto);
        assertEquals(10L, dto.getId());
        assertEquals("studente_mario", dto.getUsername());
        assertEquals("Mario", dto.getNome());
        assertEquals("STUDENTE", dto.getRuolo());
        assertEquals(1, dto.getAnnoCorso());
        assertTrue(dto.isAttivo());
    }

    @Test
    @DisplayName("toDto | studente anno 2 | anno corso mappato correttamente")
    void testToDto_StudenteAnnoDue_AnnoCorsoMappato() {
        Studente studente = new Studente();
        studente.setId(11L);
        studente.setUsername("s2");
        studente.setAnnoCorso(2);

        UtenteResponse dto = mapper.toDto(studente);

        assertEquals(2, dto.getAnnoCorso());
        assertEquals("STUDENTE", dto.getRuolo());
    }

    @Test
    @DisplayName("toDto | campi non pertinenti allo studente | null nei campi azienda e specializzazione")
    void testToDto_CampiNonPertinenti_NullNeiCampiAziendaESpecializzazione() {
        Studente studente = new Studente();
        studente.setId(12L);
        studente.setUsername("s3");

        UtenteResponse dto = mapper.toDto(studente);

        assertNull(dto.getSpecializzazione());
        assertNull(dto.getAziendaId());
        assertNull(dto.getAziendaNome());
        assertNull(dto.getDownloadUrl());
    }

    @Test
    @DisplayName("toDto | null input | restituisce null")
    void testToDto_NullInput_RestitoisceNull() {
        assertNull(mapper.toDto(null));
    }

    @Test
    @DisplayName("toDtoList | lista di studenti | tutti con ruolo STUDENTE")
    void testToDtoList_ListaDiStudenti_TuttiConRuoloStudente() {
        Studente s1 = new Studente();
        s1.setId(1L);
        s1.setUsername("s1");
        s1.setAnnoCorso(1);
        Studente s2 = new Studente();
        s2.setId(2L);
        s2.setUsername("s2");
        s2.setAnnoCorso(2);

        List<UtenteResponse> result = mapper.toDtoList(List.of(s1, s2));

        assertEquals(2, result.size());
        assertTrue(result.stream().allMatch(r -> "STUDENTE".equals(r.getRuolo())));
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
