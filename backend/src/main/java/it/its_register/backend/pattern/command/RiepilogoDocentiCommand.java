package it.its_register.backend.pattern.command;

import it.its_register.backend.dto.ExportConfig;
import it.its_register.backend.pattern.strategy.ExportStrategy;
import it.its_register.backend.pattern.strategy.RiepilogoDocentiData;
import lombok.RequiredArgsConstructor;

/**
 * Command che genera il riepilogo ore svolte per docente nel formato
 * RIEPILOGO_Ore_Svolte_Docenti.
 */
@RequiredArgsConstructor
public class RiepilogoDocentiCommand implements ExportCommand {

    private final ExportStrategy<RiepilogoDocentiData> strategy;
    private final it.its_register.backend.service.definition.PresenzaService presenzaService;
    private final ExportConfig config;
    private final Long edizioneId;
    private final int anno;
    private final String jobId;

    @Override
    public byte[] execute() {
        RiepilogoDocentiData data = presenzaService.aggregaDocenti(edizioneId, anno);
        return strategy.serialize(data, config);
    }

    @Override
    public String getJobId() {
        return jobId;
    }
}
