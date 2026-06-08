package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.UtenteResponse;
import it.its_register.backend.dto.response.UtenteRidottoResponse;
import it.its_register.backend.model.*;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.*;

class UtenteMapperTest {

    private final UtenteMapper mapper = new UtenteMapperImpl();

    @Test
    @DisplayName("toDto | passwordHash mai esposto nel DTO ADMIN")
    void testToDto_PasswordHashNonEsposto_ComportamentoAtteso() {
        // setup
        Tutor tutor = new Tutor();
        tutor.setId(1L);
        tutor.setUsername("tutor_test");
        tutor.setNome("Mario");
        tutor.setCognome("Rossi");
        tutor.setEmail("mario@test.it");
        tutor.setPasswordHash("$2a$10$secretHash");
        tutor.setAttivo(true);

        // call
        UtenteResponse dto = mapper.toDto(tutor);

        // assert — il campo passwordHash non esiste in UtenteResponse
        assertNotNull(dto);
        assertEquals("tutor_test", dto.getUsername());
        assertEquals("Mario", dto.getNome());
        // Il campo passwordHash non è nel DTO — verifica che altri campi siano corretti
        assertEquals("TUTOR", dto.getRuolo());
        assertTrue(dto.isAttivo());
    }

    @Test
    @DisplayName("toRidottoDto | vista ridotta contiene solo campi base")
    void testToRidottoDto_CampiMinimi_ComportamentoAtteso() {
        // setup
        Docente docente = new Docente();
        docente.setId(5L);
        docente.setUsername("docente_test");
        docente.setNome("Luigi");
        docente.setCognome("Verdi");

        // call
        UtenteRidottoResponse dto = mapper.toRidottoDto(docente);

        // assert
        assertEquals(5L, dto.getId());
        assertEquals("docente_test", dto.getUsername());
        assertEquals("Luigi", dto.getNome());
        assertEquals("Verdi", dto.getCognome());
        assertEquals("DOCENTE", dto.getRuolo());
    }

    @Test
    @DisplayName("toDto | null input restituisce null")
    void testToDto_NullInput_RestitoisceNull() {
        assertNull(mapper.toDto(null));
    }
}
