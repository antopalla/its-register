package it.its_register.backend.pattern.command;

import it.its_register.backend.dto.ExportConfig;
import it.its_register.backend.dto.request.ExportRequest;
import it.its_register.backend.model.Edizione;
import it.its_register.backend.pattern.strategy.CalendarioXlsxStrategy;
import it.its_register.backend.pattern.strategy.PresenzeMensiliXlsxStrategy;
import it.its_register.backend.pattern.strategy.RiepilogoDocentiXlsxStrategy;
import it.its_register.backend.repository.EdizioneRepository;
import it.its_register.backend.service.definition.LezioneService;
import it.its_register.backend.service.definition.PresenzaService;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Component;

import java.util.Locale;

/**
 * Factory che istanzia il {@link ExportCommand} corretto a partire dalla richiesta,
 * iniettando la {@link it.its_register.backend.pattern.strategy.ExportStrategy} appropriata.
 * <p>
 * Disaccoppia il chiamante ({@code ExportServiceImpl}) dalla logica di costruzione
 * dei Command — aggiungere un nuovo tipo di export significa aggiungere un caso
 * allo switch e creare Command + Strategy, senza toccare il service.
 * </p>
 */
@Component
@RequiredArgsConstructor
public class CommandFactory {

    private final PresenzeMensiliXlsxStrategy presenzaStrategy;
    private final RiepilogoDocentiXlsxStrategy riepilogoStrategy;
    private final CalendarioXlsxStrategy calendarioStrategy;
    private final PresenzaService presenzaService;
    private final LezioneService lezioneService;
    private final EdizioneRepository edizioneRepository;

    @Value("${spring.application.name:ITS Register}")
    private String nomeIstituto;

    /**
     * Crea il Command corretto per il tipo di export richiesto.
     *
     * @param request la richiesta con tipo, edizione e filtri
     * @param jobId   l'UUID del job su DB (già creato in stato PENDING)
     * @return il Command pronto per essere accodato in {@link ExportQueue}
     * @throws IllegalArgumentException se il tipo export non è riconosciuto
     */
    public ExportCommand create(ExportRequest request, String jobId) {
        int mese = request.getMese() != null ? request.getMese() : 1;
        int anno = request.getAnno() != null ? request.getAnno() : java.time.LocalDate.now().getYear();

        Edizione edizione = edizioneRepository.findByIdWithFinanziamento(request.getEdizioneId())
                .orElseThrow(() -> new IllegalArgumentException(
                        "Edizione non trovata: " + request.getEdizioneId()));

        String nomeFinanziamento = "";
        if (edizione.getFinanziamento() != null) {
            it.its_register.backend.model.Finanziamento f = edizione.getFinanziamento();
            nomeFinanziamento = (f.getDescrizione() != null && !f.getDescrizione().isBlank())
                    ? f.getDescrizione()
                    : f.getCodiceBando();
        }

        ExportConfig config = new ExportConfig(
                nomeIstituto,
                request.getEdizioneId(),
                edizione.getNome(),
                mese,
                anno,
                Locale.ITALIAN,
                edizione.getAnnoAccademico(),
                "",
                nomeFinanziamento
        );

        return switch (request.getTipo()) {
            case PRESENZE_MENSILI ->
                new PresenzeMensiliCommand(presenzaStrategy, presenzaService, config,
                        request.getEdizioneId(), jobId);
            case RIEPILOGO_DOCENTI ->
                new RiepilogoDocentiCommand(riepilogoStrategy, presenzaService, config,
                        request.getEdizioneId(), anno, jobId);
            case CALENDARIO ->
                new CalendarioCommand(calendarioStrategy, lezioneService, config,
                        request.getEdizioneId(), jobId);
        };
    }
}
