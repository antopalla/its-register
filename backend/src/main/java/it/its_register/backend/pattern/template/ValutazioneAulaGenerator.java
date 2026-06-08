package it.its_register.backend.pattern.template;

import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.model.Studente;
import it.its_register.backend.model.Voto;
import it.its_register.backend.repository.ModuloRepository;
import it.its_register.backend.repository.StudenteRepository;
import it.its_register.backend.repository.VotoRepository;
import it.its_register.backend.service.definition.PresenzaService;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Genera la Valutazione d'Aula al termine del modulo.
 * Recupera: voti (IN_ITINERE e FINALE) e percentuali presenze per ogni studente.
 */
@Component
@RequiredArgsConstructor
public class ValutazioneAulaGenerator extends AbstractDocumentoGenerator {

    private final ModuloRepository moduloRepository;
    private final VotoRepository votoRepository;
    private final StudenteRepository studenteRepository;
    private final PresenzaService presenzaService;

    @Override
    @Transactional(readOnly = true)
    protected ModuloData fetchData(Long moduloId, Long edizioneId) {
        var modulo = moduloRepository.findById(moduloId)
                .orElseThrow(() -> new ResourceNotFoundException("Modulo", moduloId));

        // Ogni studente attivo compare nel PDF anche se non ha ancora voti.
        List<Studente> studenti = studenteRepository.findAttiviByEdizioneId(edizioneId);

        // Per ogni studente recupera i voti (può essere lista vuota)
        Map<Studente, List<Voto>> votiPerStudente = new HashMap<>();
        Map<Studente, Double> percentualePresenze = new HashMap<>();

        for (Studente studente : studenti) {
            List<Voto> votiStudente = votoRepository.findByStudenteIdAndModuloId(studente.getId(), moduloId);
            votiPerStudente.put(studente, votiStudente);

            double perc = presenzaService.calcolaPercentualePresenze(studente.getId(), moduloId);
            percentualePresenze.put(studente, perc);
        }

        return ModuloData.builder()
                .modulo(modulo)
                .votiPerStudente(votiPerStudente)
                .percentualePresenze(percentualePresenze)
                .build();
    }

    @Override
    protected DocumentoGenerato buildDocument(ModuloData data) {
        DocumentoGenerato.Builder builder = DocumentoGenerato.builder()
                .titolo("Valutazione d'Aula")
                .sottotitolo("Modulo: " + data.getModulo().getNome());

        if (data.getVotiPerStudente() != null) {
            for (Map.Entry<Studente, List<Voto>> entry : data.getVotiPerStudente().entrySet()) {
                Studente studente = entry.getKey();
                List<Voto> voti = entry.getValue();

                String riassuntoVoti = voti.stream()
                        .map(v -> v.getTipo().name() + ": " + v.getValore())
                        .collect(java.util.stream.Collectors.joining(", "));

                double presenze = data.getPercentualePresenzePerStudente() != null
                        ? data.getPercentualePresenzePerStudente().getOrDefault(studente, 0.0)
                        : 0.0;

                String contenuto = "Voti: " + riassuntoVoti + "\n" +
                                   String.format("Presenze: %.1f%%", presenze);

                builder.sezione(studente.getCognome() + " " + studente.getNome(), contenuto);
            }
        }

        return builder.build();
    }
}
