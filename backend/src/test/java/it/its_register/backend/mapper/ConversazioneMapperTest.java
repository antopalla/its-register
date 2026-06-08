package it.its_register.backend.mapper;

import it.its_register.backend.model.ConversazionePartecipante;
import it.its_register.backend.model.RuoloPartecipante;
import it.its_register.backend.model.Tutor;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.time.LocalDateTime;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

class ConversazioneMapperTest {

    private final ConversazioneMapper mapper = new ConversazioneMapperImpl();

    @Test
    @DisplayName("partecipantiToRidotto | null restituisce lista vuota")
    void testPartecipantiToRidotto_Null_RestitoisceNull() {
        var result = mapper.partecipantiToRidotto(null);

        assertNotNull(result);
        assertTrue(result.isEmpty());
    }

    @Test
    @DisplayName("partecipantiToRidotto | partecipante mappato a DTO ridotto")
    void testPartecipantiToRidotto_ListaPartecipanti_RidottoCorretta() {
        Tutor tutor = new Tutor();
        tutor.setId(2L);
        tutor.setUsername("tutor_test");
        tutor.setNome("T");
        tutor.setCognome("Test");

        ConversazionePartecipante partecipante = ConversazionePartecipante.builder()
                .utente(tutor)
                .ruolo(RuoloPartecipante.MEMBRO)
                .dataIngresso(LocalDateTime.now())
                .build();

        var result = mapper.partecipantiToRidotto(List.of(partecipante));

        assertEquals(1, result.size());
        assertEquals(2L, result.getFirst().getId());
        assertEquals("TUTOR", result.getFirst().getRuolo());
    }
}
