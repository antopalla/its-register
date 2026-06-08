package it.its_register.backend.pattern.command;

import it.its_register.backend.dto.ExportConfig;
import it.its_register.backend.pattern.strategy.ExportStrategy;
import it.its_register.backend.pattern.strategy.PresenzeCorsoData;
import lombok.RequiredArgsConstructor;

/**
 * Command che genera il registro presenze dell'intero corso nel formato CONTROLLO_PRESENZE.
 * <p>
 * Al momento dell'esecuzione recupera i dati aggregati multi-mese dal
 * {@code PresenzaService} e li passa alla {@link ExportStrategy} iniettata — binding dinamico.
 * </p>
 */
@RequiredArgsConstructor
public class PresenzeMensiliCommand implements ExportCommand {

    private final ExportStrategy<PresenzeCorsoData> strategy;
    private final it.its_register.backend.service.definition.PresenzaService presenzaService;
    private final ExportConfig config;
    private final Long edizioneId;
    private final String jobId;

    @Override
    public byte[] execute() {
        PresenzeCorsoData data = presenzaService.aggregaCurso(edizioneId);
        return strategy.serialize(data, config);
    }

    @Override
    public String getJobId() {
        return jobId;
    }
}
