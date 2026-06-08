package it.its_register.backend.pattern.template;

import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.model.Docente;
import it.its_register.backend.model.DocenteModulo;
import it.its_register.backend.repository.DocenteModuloRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Component;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.List;

/**
 * Genera la Dichiarazione del Docente al termine del modulo.
 * Recupera: info docente, nome modulo, ore assegnate vs svolte, data firma, edizione.
 */
@Component
@RequiredArgsConstructor
public class DichiarazioneDocenteGenerator extends AbstractDocumentoGenerator {

    private final DocenteModuloRepository docenteModuloRepository;

    @Override
    protected ModuloData fetchData(Long moduloId, Long edizioneId) {
        List<DocenteModulo> assegnazioni = docenteModuloRepository.findByModuloId(moduloId);
        if (assegnazioni.isEmpty()) {
            throw new ResourceNotFoundException("DocenteModulo per modulo", moduloId);
        }

        // Usa la prima assegnazione (un modulo può avere un docente per edizione)
        DocenteModulo dm = assegnazioni.get(0);

        return ModuloData.builder()
                .modulo(dm.getModulo())
                .docente((Docente) dm.getDocente())
                .oreAssegnate(dm.getOreAssegnate())
                .dataFirma(LocalDate.now())
                .nomeEdizione(dm.getEdizione().getNome())
                .build();
    }

    @Override
    protected DocumentoGenerato buildDocument(ModuloData data) {
        DateTimeFormatter fmt = DateTimeFormatter.ofPattern("dd/MM/yyyy");

        return DocumentoGenerato.builder()
                .titolo("Dichiarazione del Docente")
                .sottotitolo("Modulo: " + data.getModulo().getNome() +
                             " — Edizione: " + data.getNomeEdizione())
                .sezione("Docente",
                        data.getDocente().getCognome() + " " + data.getDocente().getNome())
                .sezione("Ore assegnate",
                        String.valueOf(data.getOreAssegnate()))
                .sezione("Data firma",
                        data.getDataFirma().format(fmt))
                .sezione("Dichiarazione",
                        "Il sottoscritto dichiara di aver svolto le ore di insegnamento " +
                        "previste per il modulo sopra indicato.")
                .build();
    }
}
