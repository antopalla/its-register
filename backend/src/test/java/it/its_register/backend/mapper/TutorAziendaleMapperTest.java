package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.UtenteResponse;
import it.its_register.backend.model.Azienda;
import it.its_register.backend.model.TutorAziendale;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Test unitari per {@link TutorAziendaleMapper}.
 * <p>
 * Verifica che i campi dell'azienda associata (id e ragione sociale) siano
 * mappati correttamente nei campi {@code aziendaId}/{@code aziendaNome} del DTO,
 * e che il ruolo sia impostato al valore fisso "TUTOR_AZ".
 * </p>
 */
class TutorAziendaleMapperTest {

    private final TutorAziendaleMapper mapper = new TutorAziendaleMapperImpl();

    @Test
    @DisplayName("toDto | tutor con azienda associata | id e nome azienda mappati")
    void testToDto_TutorConAzienda_IdENomeAziendaMappati() {
        Azienda az = Azienda.builder()
                .id(5L)
                .ragioneSociale("Tech Srl")
                .pIva("01234567890")
                .build();

        TutorAziendale ta = new TutorAziendale();
        ta.setId(1L);
        ta.setUsername("tutor_az_mario");
        ta.setNome("Mario");
        ta.setCognome("Conti");
        ta.setEmail("mario.conti@tech.it");
        ta.setAttivo(true);
        ta.setAzienda(az);

        UtenteResponse dto = mapper.toDto(ta);

        assertNotNull(dto);
        assertEquals(1L, dto.getId());
        assertEquals("tutor_az_mario", dto.getUsername());
        assertEquals("TUTOR_AZ", dto.getRuolo());
        assertEquals(5L, dto.getAziendaId());
        assertEquals("Tech Srl", dto.getAziendaNome());
        assertTrue(dto.isAttivo());
    }

    @Test
    @DisplayName("toDto | tutor senza azienda | aziendaId e aziendaNome null")
    void testToDto_TutorSenzaAzienda_AziendaIdENomeNull() {
        TutorAziendale ta = new TutorAziendale();
        ta.setId(2L);
        ta.setUsername("ta2");
        ta.setAzienda(null);

        UtenteResponse dto = mapper.toDto(ta);

        assertNull(dto.getAziendaId());
        assertNull(dto.getAziendaNome());
        assertEquals("TUTOR_AZ", dto.getRuolo());
    }

    @Test
    @DisplayName("toDto | campi non pertinenti | null in annoCorso, specializzazione e oreAssenza")
    void testToDto_CampiNonPertinenti_NullNeiCampiNonPertinenti() {
        TutorAziendale ta = new TutorAziendale();
        ta.setId(3L);
        ta.setUsername("ta3");

        UtenteResponse dto = mapper.toDto(ta);

        assertNull(dto.getAnnoCorso());
        assertNull(dto.getSpecializzazione());
        assertNull(dto.getOreAssenza());
        assertNull(dto.getDownloadUrl());
    }

    @Test
    @DisplayName("toDto | null input | restituisce null")
    void testToDto_NullInput_RestitoisceNull() {
        assertNull(mapper.toDto(null));
    }

    @Test
    @DisplayName("toDtoList | lista di tutor aziendali | tutti con ruolo TUTOR_AZ")
    void testToDtoList_ListaDiTutorAziendali_TuttiConRuoloTutorAz() {
        Azienda az = Azienda.builder().id(1L).ragioneSociale("Az").pIva("00000000000").build();

        TutorAziendale ta1 = new TutorAziendale();
        ta1.setId(1L);
        ta1.setUsername("ta1");
        ta1.setAzienda(az);

        TutorAziendale ta2 = new TutorAziendale();
        ta2.setId(2L);
        ta2.setUsername("ta2");
        ta2.setAzienda(az);

        List<UtenteResponse> result = mapper.toDtoList(List.of(ta1, ta2));

        assertEquals(2, result.size());
        assertTrue(result.stream().allMatch(r -> "TUTOR_AZ".equals(r.getRuolo())));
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
