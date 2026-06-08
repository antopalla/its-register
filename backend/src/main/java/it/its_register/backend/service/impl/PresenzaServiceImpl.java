package it.its_register.backend.service.impl;

import it.its_register.backend.model.*;
import it.its_register.backend.pattern.strategy.PresenzeCorsoData;
import it.its_register.backend.pattern.strategy.PresenzeMensiliData;
import it.its_register.backend.pattern.strategy.RiepilogoDocentiData;
import it.its_register.backend.repository.*;
import it.its_register.backend.service.definition.PresenzaService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.YearMonth;
import java.time.temporal.ChronoUnit;
import java.util.*;
import java.util.stream.Collectors;

/**
 * Implementazione di {@link PresenzaService} per l'aggregazione dei dati di presenza usati negli export.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class PresenzaServiceImpl implements PresenzaService {

    private final LezioneRepository  lezioneRepository;
    private final AssenzaRepository  assenzaRepository;
    private final StudenteRepository studenteRepository;
    private final DocenteModuloRepository docenteModuloRepository;
    private final EdizioneRepository edizioneRepository;

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional(readOnly = true)
    public PresenzeMensiliData aggregaPerMese(Long edizioneId, int mese, int anno) {
        YearMonth periodo = YearMonth.of(anno, mese);

        // Lezioni del mese in questa edizione
        List<Lezione> lezioniMese = lezioneRepository.findByEdizioneId(edizioneId)
                .stream()
                .filter(l -> l.getStatoEnum() == StatoLezioneEnum.COMPLETATA)
                .filter(l -> YearMonth.from(l.getData()).equals(periodo))
                .sorted(Comparator.comparing(Lezione::getData))
                .toList();

        List<LocalDate> giorniConLezione = lezioniMese.stream()
                .map(Lezione::getData)
                .distinct()
                .sorted()
                .toList();

        List<Studente> studenti = studenteRepository.findAttiviByEdizioneId(edizioneId);

        // Tutte le assenze del mese in 1 query
        List<Long> lezioneIds = lezioniMese.stream().map(Lezione::getId).toList();
        List<Assenza> tutteLeAssenze = assenzaRepository.findByLezioneIdIn(lezioneIds);
        Map<Long, List<Assenza>> assenzePerLezione = tutteLeAssenze.stream()
                .collect(Collectors.groupingBy(a -> a.getLezione().getId()));

        // Per ogni studente, calcola ore presenziate per ogni giorno
        Map<Long, Map<LocalDate, Double>> presenze = new HashMap<>();
        for (Studente studente : studenti) {
            Map<LocalDate, Double> presenzeStudente = new HashMap<>();

            for (Lezione lezione : lezioniMese) {
                double oreLezione = ChronoUnit.MINUTES.between(
                        lezione.getOrarioInizio(), lezione.getOrarioFine()) / 60.0;

                // Recupera le assenze dello studente per questa lezione (in-memory)
                List<Assenza> assenze = assenzePerLezione
                        .getOrDefault(lezione.getId(), List.of())
                        .stream()
                        .filter(a -> a.getStudente().getId().equals(studente.getId()))
                        .toList();

                double oreAssenza = assenze.stream()
                        .mapToDouble(a -> ChronoUnit.MINUTES.between(a.getOrarioInizio(), a.getOrarioFine()) / 60.0)
                        .sum();

                double orePresenziate = Math.max(0, oreLezione - oreAssenza);

                // Somma le ore per giorno (potrebbero esserci più lezioni nello stesso giorno)
                presenzeStudente.merge(lezione.getData(), orePresenziate, Double::sum);
            }

            presenze.put(studente.getId(), presenzeStudente);
        }

        return new PresenzeMensiliData(studenti, giorniConLezione, presenze, "Tutor");
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional(readOnly = true)
    public PresenzeCorsoData aggregaCurso(Long edizioneId) {
        // Tutte le lezioni COMPLETATA dell'edizione
        List<Lezione> tutteLeLezioni = lezioneRepository.findByEdizioneId(edizioneId)
                .stream()
                .filter(l -> l.getStatoEnum() == StatoLezioneEnum.COMPLETATA)
                .sorted(Comparator.comparing(Lezione::getData))
                .toList();

        List<Studente> studenti = studenteRepository.findAttiviByEdizioneId(edizioneId);

        // Raggruppa lezioni per YearMonth, mantieni ordine crescente
        Map<YearMonth, List<Lezione>> lezioniPerMese = tutteLeLezioni.stream()
                .collect(Collectors.groupingBy(
                        l -> YearMonth.from(l.getData()),
                        java.util.TreeMap::new,
                        Collectors.toList()
                ));

        List<PresenzeCorsoData.MeseData> mesi = new ArrayList<>();

        for (Map.Entry<YearMonth, List<Lezione>> entry : lezioniPerMese.entrySet()) {
            YearMonth periodo = entry.getKey();
            List<Lezione> lezioniMese = entry.getValue();

            List<LocalDate> giorniConLezione = lezioniMese.stream()
                    .map(Lezione::getData)
                    .distinct()
                    .sorted()
                    .toList();

            // Tutte le assenze del mese in 1 query
            List<Long> lezioneIds = lezioniMese.stream().map(Lezione::getId).toList();
            List<Assenza> tutteLeAssenze = assenzaRepository.findByLezioneIdIn(lezioneIds);
            Map<Long, List<Assenza>> assenzePerLezione = tutteLeAssenze.stream()
                    .collect(Collectors.groupingBy(a -> a.getLezione().getId()));

            // oreTotaliPerGiorno: somma delle durate di tutte le lezioni di quel giorno
            Map<LocalDate, Double> oreTotaliPerGiorno = new HashMap<>();
            for (Lezione lezione : lezioniMese) {
                double oreLezione = ChronoUnit.MINUTES.between(
                        lezione.getOrarioInizio(), lezione.getOrarioFine()) / 60.0;
                oreTotaliPerGiorno.merge(lezione.getData(), oreLezione, Double::sum);
            }

            // presenze per studente
            Map<Long, Map<LocalDate, Double>> presenze = new HashMap<>();
            for (Studente studente : studenti) {
                Map<LocalDate, Double> presenzeStudente = new HashMap<>();

                for (Lezione lezione : lezioniMese) {
                    double oreLezione = ChronoUnit.MINUTES.between(
                            lezione.getOrarioInizio(), lezione.getOrarioFine()) / 60.0;

                    List<Assenza> assenze = assenzePerLezione
                            .getOrDefault(lezione.getId(), List.of())
                            .stream()
                            .filter(a -> a.getStudente().getId().equals(studente.getId()))
                            .toList();

                    double oreAssenza = assenze.stream()
                            .mapToDouble(a -> ChronoUnit.MINUTES.between(
                                    a.getOrarioInizio(), a.getOrarioFine()) / 60.0)
                            .sum();

                    double orePresenziate = Math.max(0, oreLezione - oreAssenza);
                    presenzeStudente.merge(lezione.getData(), orePresenziate, Double::sum);
                }

                presenze.put(studente.getId(), presenzeStudente);
            }

            mesi.add(new PresenzeCorsoData.MeseData(periodo, giorniConLezione, presenze, oreTotaliPerGiorno));
        }

        return new PresenzeCorsoData(studenti, mesi, "Tutor");
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional(readOnly = true)
    public RiepilogoDocentiData aggregaDocenti(Long edizioneId, int anno) {
        // JOIN FETCH su docente e modulo
        List<DocenteModulo> assegnazioni =
                docenteModuloRepository.findByEdizioneIdWithDocentiAndModuli(edizioneId);

        Map<String, Integer> orePreviste = new HashMap<>();
        Map<String, Map<LocalDate, Double>> oreSvoltePerData = new HashMap<>();
        List<RiepilogoDocentiData.Riga> docentiModuli = new ArrayList<>();

        for (DocenteModulo dm : assegnazioni) {
            Docente docente = dm.getDocente();
            Modulo  modulo  = dm.getModulo();
            String  chiave  = docente.getId() + "_" + modulo.getId();

            // Estrai valori plain mentre la sessione è ancora aperta
            docentiModuli.add(new RiepilogoDocentiData.Riga(
                    docente.getId(),
                    docente.getCognome() + " " + docente.getNome(),
                    modulo.getId(),
                    modulo.getNome()
            ));

            orePreviste.put(chiave, dm.getOreAssegnate());

            // Calcola ore svolte per data dalle lezioni completate
            Map<LocalDate, Double> oreSvolte = new HashMap<>();
            lezioneRepository.findByModuloIdAndEdizioneId(modulo.getId(), edizioneId)
                    .stream()
                    .filter(l -> l.getStatoEnum() == StatoLezioneEnum.COMPLETATA)
                    .filter(l -> l.getData().getYear() == anno)
                    .forEach(l -> {
                        double ore = ChronoUnit.MINUTES.between(l.getOrarioInizio(), l.getOrarioFine()) / 60.0;
                        oreSvolte.merge(l.getData(), ore, Double::sum);
                    });

            oreSvoltePerData.put(chiave, oreSvolte);
        }

        return new RiepilogoDocentiData(docentiModuli, orePreviste, oreSvoltePerData);
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional(readOnly = true)
    public double calcolaPercentualePresenze(Long studenteId, Long moduloId) {
        List<Lezione> lezioni = lezioneRepository.findByModuloId(moduloId)
                .stream()
                .filter(l -> l.getStatoEnum() == StatoLezioneEnum.COMPLETATA)
                .toList();

        if (lezioni.isEmpty()) return 100.0;

        double oreTotali  = lezioni.stream()
                .mapToDouble(l -> ChronoUnit.MINUTES.between(l.getOrarioInizio(), l.getOrarioFine()) / 60.0)
                .sum();

        double oreAssenza = assenzaRepository.findByStudenteId(studenteId)
                .stream()
                .filter(a -> lezioni.stream().anyMatch(l -> l.getId().equals(a.getLezione().getId())))
                .mapToDouble(a -> ChronoUnit.MINUTES.between(a.getOrarioInizio(), a.getOrarioFine()) / 60.0)
                .sum();

        return oreTotali > 0 ? ((oreTotali - oreAssenza) / oreTotali) * 100.0 : 100.0;
    }
}
