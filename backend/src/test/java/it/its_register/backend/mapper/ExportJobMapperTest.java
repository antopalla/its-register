package it.its_register.backend.mapper;

import it.its_register.backend.model.ExportJob;
import it.its_register.backend.model.StatoExport;
import it.its_register.backend.model.TipoExport;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;

class ExportJobMapperTest {

    private final ExportJobMapper mapper = new ExportJobMapperImpl();

    @Test
    @DisplayName("toResponse e toStatusResponse")
    void testMapping_CampiValidi_TuttiICampiMappatiCorrettamente() {
        ExportJob job = ExportJob.builder()
                .id("uuid-1")
                .tipo(TipoExport.CALENDARIO)
                .stato(StatoExport.PENDING)
                .build();

        var response = mapper.toResponse(job);
        assertEquals("uuid-1", response.getJobId());
        assertEquals("PENDING", response.getStato());

        var status = mapper.toStatusResponse(job);
        assertEquals("uuid-1", status.getJobId());
    }
}
