package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.PasswordResetRequestResponse;
import it.its_register.backend.model.PasswordResetRequest;
import it.its_register.backend.model.StatoReset;
import it.its_register.backend.model.Tutor;
import it.its_register.backend.model.Utente;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.time.LocalDateTime;

import static org.junit.jupiter.api.Assertions.*;

class PasswordResetRequestMapperTest {

    private final PasswordResetRequestMapper mapper = new PasswordResetRequestMapperImpl();

    @Test
    @DisplayName("toDto | null restituisce null")
    void testToDto_Null_RestitoisceNull() {
        assertNull(mapper.toDto(null));
    }

    @Test
    @DisplayName("toDto | utente flat correttamente")
    void testToDto_EntitaValida_CampiMappatiCorrettamente() {
        Utente utente = new Tutor();
        utente.setId(5L);
        utente.setUsername("tutor_test");
        utente.setNome("Tutor");
        utente.setCognome("Test");
        PasswordResetRequest request = PasswordResetRequest.builder()
                .id(1L)
                .utente(utente)
                .stato(StatoReset.APERTA)
                .dataRichiesta(LocalDateTime.now())
                .build();

        PasswordResetRequestResponse dto = mapper.toDto(request);

        assertEquals(1L, dto.getId());
        assertEquals(5L, dto.getUtenteId());
        assertEquals("tutor_test", dto.getUtenteUsername());
        assertEquals("Tutor", dto.getUtenteNome());
        assertEquals("APERTA", dto.getStato());
    }

    @Test
    @DisplayName("toDtoList | null input restituisce null")
    void testToDtoList_Null_RestitoisceNull() {
        assertNull(mapper.toDtoList(null));
    }
}
