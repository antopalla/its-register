package it.its_register.backend.service.impl;

import it.its_register.backend.dto.request.AziendaRequest;
import it.its_register.backend.dto.response.AziendaDetailResponse;
import it.its_register.backend.dto.response.AziendaResponse;
import it.its_register.backend.exception.ConflictException;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.mapper.AziendaMapper;
import it.its_register.backend.model.Azienda;
import it.its_register.backend.repository.AziendaRepository;
import it.its_register.backend.repository.StageRepository;
import it.its_register.backend.repository.UtenteRepository;
import it.its_register.backend.service.definition.AziendaService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * Implementazione di {@link AziendaService} per la gestione delle aziende ospitanti.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class AziendaServiceImpl implements AziendaService {

    private final AziendaRepository aziendaRepository;
    private final AziendaMapper     aziendaMapper;
    private final StageRepository   stageRepository;
    private final UtenteRepository  utenteRepository;

    /** {@inheritDoc} */
    @Override
    public List<AziendaResponse> ottieniTutte() {
        return aziendaMapper.toDtoList(aziendaRepository.findAll());
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional(readOnly = true)
    public AziendaDetailResponse ottieniDettaglio(Long id) {
        Azienda azienda = aziendaRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Azienda", id));

        List<AziendaDetailResponse.TutorAziendaleInfo> tutorInfoList =
                utenteRepository.findTutorAziendaliByAziendaId(id)
                        .stream()
                        .map(ta -> AziendaDetailResponse.TutorAziendaleInfo.builder()
                                .id(ta.getId())
                                .nome(ta.getNome())
                                .cognome(ta.getCognome())
                                .build())
                        .toList();

        List<AziendaDetailResponse.StageInfo> stageInfoList =
                stageRepository.findByAziendaId(id)
                        .stream()
                        .map(s -> AziendaDetailResponse.StageInfo.builder()
                                .id(s.getId())
                                .stato(s.getStato().name())
                                .dataInizio(s.getDataInizio())
                                .dataFine(s.getDataFine())
                                .oreTotali(s.getOreTotali())
                                .tutorAziendaleId(s.getTutorAziendale() != null ? s.getTutorAziendale().getId() : null)
                                .studenteId(s.getStudente().getId())
                                .studenteNome(s.getStudente().getNome())
                                .studenteCognome(s.getStudente().getCognome())
                                .annoCorso(s.getStudente().getAnnoCorso())
                                .build())
                        .toList();

        return AziendaDetailResponse.builder()
                .id(azienda.getId())
                .ragioneSociale(azienda.getRagioneSociale())
                .pIva(azienda.getPIva())
                .sedeLegale(azienda.getSedeLegale())
                .referente(azienda.getReferente())
                .telefono(azienda.getTelefono())
                .email(azienda.getEmail())
                .tutorAziendali(tutorInfoList)
                .stage(stageInfoList)
                .build();
    }

    /** {@inheritDoc} */
    @Override
    @Transactional
    public AziendaResponse crea(AziendaRequest request) {
        if (aziendaRepository.existsByPIva(request.getPIva())) {
            throw new ConflictException("Azienda già presente con partita IVA: " + request.getPIva());
        }
        Azienda azienda = Azienda.builder()
                .ragioneSociale(request.getRagioneSociale())
                .pIva(request.getPIva())
                .sedeLegale(request.getSedeLegale())
                .referente(request.getReferente())
                .telefono(request.getTelefono())
                .email(request.getEmail())
                .build();
        aziendaRepository.save(azienda);
        log.info("Azienda creata: ragioneSociale={}", azienda.getRagioneSociale());
        return aziendaMapper.toDto(azienda);
    }

    /** {@inheritDoc} */
    @Override
    @Transactional
    public AziendaResponse aggiorna(Long id, AziendaRequest request) {
        Azienda azienda = aziendaRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Azienda", id));
        azienda.setRagioneSociale(request.getRagioneSociale());
        azienda.setEmail(request.getEmail());
        azienda.setReferente(request.getReferente());
        azienda.setTelefono(request.getTelefono());
        azienda.setSedeLegale(request.getSedeLegale());
        aziendaRepository.save(azienda);
        return aziendaMapper.toDto(azienda);
    }

    /** {@inheritDoc} */
    @Override
    @Transactional
    public void elimina(Long id) {
        if (!aziendaRepository.existsById(id)) {
            throw new ResourceNotFoundException("Azienda", id);
        }
        aziendaRepository.deleteById(id);
        log.info("Azienda eliminata: id={}", id);
    }
}

