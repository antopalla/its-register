package it.its_register.backend.service.impl;

import it.its_register.backend.dto.request.ModuloRequest;
import it.its_register.backend.dto.response.GateValutazioneResponse;
import it.its_register.backend.dto.response.ModuloResponse;
import it.its_register.backend.dto.response.RiepilogoAula;
import it.its_register.backend.dto.response.StudenteValutazioneRow;
import it.its_register.backend.dto.response.ValutazioneAulaPreviewResponse;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.mapper.ModuloMapper;
import it.its_register.backend.model.IscrizioneEdizione;
import it.its_register.backend.model.Lezione;
import it.its_register.backend.model.Modulo;
import it.its_register.backend.model.StatoIscrizione;
import it.its_register.backend.model.StatoLezioneEnum;
import it.its_register.backend.model.TipoVoto;
import it.its_register.backend.model.Voto;
import it.its_register.backend.pattern.template.SchedaStudenteGenerator;
import it.its_register.backend.repository.IscrizioneEdizioneRepository;
import it.its_register.backend.repository.LezioneRepository;
import it.its_register.backend.repository.ModuloRepository;
import it.its_register.backend.repository.DocenteModuloRepository;
import it.its_register.backend.repository.VotoRepository;
import it.its_register.backend.service.definition.ModuloService;
import it.its_register.backend.service.definition.PresenzaService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Duration;
import java.util.ArrayList;
import java.util.List;
import java.util.OptionalDouble;

/**
 * Implementazione di {@link ModuloService} per la gestione dei moduli didattici.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class ModuloServiceImpl implements ModuloService {

    private final ModuloRepository moduloRepository;
    private final ModuloMapper     moduloMapper;
    private final LezioneRepository lezioneRepository;
    private final DocenteModuloRepository docenteModuloRepository;
    private final IscrizioneEdizioneRepository iscrizioneEdizioneRepository;
    private final VotoRepository votoRepository;
    private final PresenzaService presenzaService;
    private final SchedaStudenteGenerator schedaStudenteGenerator;

    /** {@inheritDoc} */
    @Override
    public List<ModuloResponse> ottieniTutti() {
        return moduloMapper.toDtoList(moduloRepository.findAll());
    }

    /** {@inheritDoc} */
    @Override
    @Transactional
    public ModuloResponse crea(ModuloRequest request) {
        Modulo modulo = Modulo.builder()
                .nome(request.getNome())
                .oreTotali(request.getOreTotali())
                .descrizione(request.getDescrizione())
                .riutilizzabile(true)  // sempre true — il flag non è esposto al frontend
                .build();
        moduloRepository.save(modulo);
        log.info("Modulo creato: nome={}", modulo.getNome());
        return moduloMapper.toDto(modulo);
    }

    /** {@inheritDoc} */
    @Override
    @Transactional
    public ModuloResponse aggiorna(Long id, ModuloRequest request) {
        Modulo modulo = moduloRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Modulo", id));
        modulo.setNome(request.getNome());
        modulo.setOreTotali(request.getOreTotali());
        modulo.setDescrizione(request.getDescrizione());
        modulo.setRiutilizzabile(true);  // sempre true — il flag non è esposto al frontend
        moduloRepository.save(modulo);
        return moduloMapper.toDto(modulo);
    }

    /** {@inheritDoc} */
    @Override
    @Transactional
    public void elimina(Long id) {
        if (!moduloRepository.existsById(id)) {
            throw new ResourceNotFoundException("Modulo", id);
        }
        // Cascade manuale: rimuovi assegnazioni docente-modulo
        docenteModuloRepository.deleteByModuloId(id);
        // Cascade manuale: rimuovi lezioni con relative Assenze/Documenti
        List<Lezione> lezioniDelModulo = lezioneRepository.findByModuloId(id);
        lezioneRepository.deleteAll(lezioniDelModulo);
        moduloRepository.deleteById(id);
        log.info("Modulo eliminato: id={}", id);
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional(readOnly = true)
    public GateValutazioneResponse verificaGateValutazione(Long moduloId, Long edizioneId) {
        Modulo modulo = moduloRepository.findById(moduloId)
                .orElseThrow(() -> new ResourceNotFoundException("Modulo", moduloId));

        List<Lezione> lezioni = lezioneRepository.findByModuloIdAndEdizioneId(moduloId, edizioneId);

        List<Lezione> completate = lezioni.stream()
                .filter(l -> l.getStatoEnum() == StatoLezioneEnum.COMPLETATA)
                .toList();

        boolean tutteCompletate = completate.size() == lezioni.size() && !lezioni.isEmpty();

        long minutiTotali = completate.stream()
                .mapToLong(l -> Duration.between(l.getOrarioInizio(), l.getOrarioFine()).toMinutes())
                .sum();
        int oreCompletate = (int) (minutiTotali / 60);
        int oreRichieste = modulo.getOreTotali();

        boolean sbloccata = tutteCompletate && minutiTotali >= (long) oreRichieste * 60;

        return new GateValutazioneResponse(sbloccata, oreCompletate, oreRichieste);
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional(readOnly = true)
    public ValutazioneAulaPreviewResponse ottieniAnteprimaAulaValutazione(Long moduloId, Long edizioneId) {
        moduloRepository.findById(moduloId)
                .orElseThrow(() -> new ResourceNotFoundException("Modulo", moduloId));

        List<IscrizioneEdizione> iscrizioni = iscrizioneEdizioneRepository.findByEdizioneId(edizioneId)
                .stream()
                .filter(i -> i.getStato() == StatoIscrizione.ATTIVA)
                .toList();

        List<StudenteValutazioneRow> rows = new ArrayList<>();
        for (IscrizioneEdizione iscrizione : iscrizioni) {
            Long studenteId = iscrizione.getStudente().getId();
            String nome = iscrizione.getStudente().getNome();
            String cognome = iscrizione.getStudente().getCognome();

            List<Voto> voti = votoRepository.findByStudenteIdAndModuloId(studenteId, moduloId);

            Double votoInItinere = voti.stream()
                    .filter(v -> v.getTipo() == TipoVoto.IN_ITINERE)
                    .findFirst()
                    .map(Voto::getValore)
                    .orElse(null);

            Double votoFinale = voti.stream()
                    .filter(v -> v.getTipo() == TipoVoto.FINALE)
                    .findFirst()
                    .map(Voto::getValore)
                    .orElse(null);

            double percentualePresenze = presenzaService.calcolaPercentualePresenze(studenteId, moduloId);

            rows.add(new StudenteValutazioneRow(studenteId, nome, cognome, votoInItinere, votoFinale, percentualePresenze));
        }

        OptionalDouble optMediaVotoFinale = rows.stream()
                .filter(r -> r.getVotoFinale() != null)
                .mapToDouble(StudenteValutazioneRow::getVotoFinale)
                .average();
        Double mediaVotoFinale = optMediaVotoFinale.isPresent() ? optMediaVotoFinale.getAsDouble() : null;

        OptionalDouble optMediaPresenze = rows.stream()
                .mapToDouble(r -> r.getPercentualePresenze() != null ? r.getPercentualePresenze() : 0.0)
                .average();
        Double mediaPresenze = optMediaPresenze.isPresent() ? optMediaPresenze.getAsDouble() : null;

        RiepilogoAula riepilogo = new RiepilogoAula(mediaVotoFinale, mediaPresenze);
        log.info("Anteprima aula moduloId={} edizioneId={} studenti={}", moduloId, edizioneId, rows.size());
        return new ValutazioneAulaPreviewResponse(rows, riepilogo);
    }

    /**
     * {@inheritDoc}
     * <p>
     * Delega la generazione del PDF al {@link SchedaStudenteGenerator},
     * che implementa il pattern Template Method nel package {@code pattern/template/}.
     * </p>
     */
    @Override
    @Transactional(readOnly = true)
    public byte[] generaSchedaStudentePdf(Long moduloId, Long edizioneId, Long studenteId) {
        log.info("Generazione scheda studente PDF: moduloId={}, edizioneId={}, studenteId={}",
                moduloId, edizioneId, studenteId);
        return schedaStudenteGenerator.generate(moduloId, edizioneId, studenteId);
    }
}
