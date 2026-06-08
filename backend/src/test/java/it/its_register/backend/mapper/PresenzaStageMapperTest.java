package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.PresenzaStageResponse;
import it.its_register.backend.model.PresenzaStage;
import it.its_register.backend.model.Stage;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

class PresenzaStageMapperTest {

    private final PresenzaStageMapper mapper = new PresenzaStageMapperImpl();

    @Test
    @DisplayName("toDto | stageId flat")
    void testToDto_EntitaValida_CampiMappatiCorrettamente() {
        Stage stage = Stage.builder().id(4L).build();
        PresenzaStage presenza = PresenzaStage.builder()
                .id(1L)
                .data(LocalDate.now())
                .orarioIngresso(LocalTime.of(9, 0))
                .orarioUscita(LocalTime.of(17, 0))
                .firmata(true)
                .presente(true)
                .stage(stage)
                .build();

        PresenzaStageResponse dto = mapper.toDto(presenza);

        assertEquals(4L, dto.getStageId());
        assertTrue(dto.isFirmata());
        assertTrue(dto.isPresente());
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
