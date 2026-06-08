package it.its_register.backend.pattern.command;

import it.its_register.backend.dto.ExportConfig;
import it.its_register.backend.pattern.strategy.CalendarioData;
import it.its_register.backend.pattern.strategy.ExportStrategy;
import lombok.RequiredArgsConstructor;

/**
 * Command che genera il calendario lezioni nel formato
 * Modello_per_l_importazione_del_calendario_su_siciliafse1420.
 */
@RequiredArgsConstructor
public class CalendarioCommand implements ExportCommand {

    private final ExportStrategy<CalendarioData> strategy;
    private final it.its_register.backend.service.definition.LezioneService lezioneService;
    private final ExportConfig config;
    private final Long edizioneId;
    private final String jobId;

    @Override
    public byte[] execute() {
        CalendarioData data = lezioneService.aggregaCalendario(edizioneId);
        return strategy.serialize(data, config);
    }

    @Override
    public String getJobId() {
        return jobId;
    }
}
