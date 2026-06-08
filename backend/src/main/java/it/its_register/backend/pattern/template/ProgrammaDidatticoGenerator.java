package it.its_register.backend.pattern.template;

import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.model.Lezione;
import it.its_register.backend.model.StatoLezioneEnum;
import it.its_register.backend.repository.LezioneRepository;
import it.its_register.backend.repository.ModuloRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.stream.Collectors;

/**
 * Genera il Programma Didattico Svolto al termine del modulo.
 * Recupera: lezioni completate con argomenti e materiali caricati.
 */
@Component
@RequiredArgsConstructor
public class ProgrammaDidatticoGenerator extends AbstractDocumentoGenerator {

    private final ModuloRepository moduloRepository;
    private final LezioneRepository lezioneRepository;

    @Override
    protected ModuloData fetchData(Long moduloId, Long edizioneId) {
        var modulo = moduloRepository.findById(moduloId)
                .orElseThrow(() -> new ResourceNotFoundException("Modulo", moduloId));

        List<Lezione> lezioniSvolte = lezioneRepository.findByModuloId(moduloId)
                .stream()
                .filter(l -> StatoLezioneEnum.COMPLETATA.equals(l.getStatoEnum()))
                .sorted(java.util.Comparator.comparing(Lezione::getData))
                .collect(Collectors.toList());

        return ModuloData.builder()
                .modulo(modulo)
                .lezioniSvolte(lezioniSvolte)
                .build();
    }

    @Override
    protected DocumentoGenerato buildDocument(ModuloData data) {
        DateTimeFormatter fmt = DateTimeFormatter.ofPattern("dd/MM/yyyy");

        DocumentoGenerato.Builder builder = DocumentoGenerato.builder()
                .titolo("Programma Didattico Svolto")
                .sottotitolo("Modulo: " + data.getModulo().getNome());

        if (data.getLezioniSvolte() != null) {
            for (Lezione lezione : data.getLezioniSvolte()) {
                String contenuto = "Orario: " + lezione.getOrarioInizio() +
                                   " - " + lezione.getOrarioFine() + "\n" +
                                   (lezione.getEsercizi() != null
                                       ? "Esercizi: " + lezione.getEsercizi()
                                       : "");
                builder.sezione(
                        lezione.getData().format(fmt) + " — " + lezione.getArgomento(),
                        contenuto);
            }
        }

        return builder.build();
    }
}
