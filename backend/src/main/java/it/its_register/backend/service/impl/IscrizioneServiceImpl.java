package it.its_register.backend.service.impl;

import it.its_register.backend.dto.request.AggiornaStatoIscrizioneRequest;
import it.its_register.backend.dto.response.IscrizioneEdizioneResponse;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.mapper.IscrizioneEdizioneMapper;
import it.its_register.backend.model.IscrizioneEdizione;
import it.its_register.backend.repository.IscrizioneEdizioneRepository;
import it.its_register.backend.service.definition.IscrizioneService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;

/**
 * Implementazione di {@link IscrizioneService} per la gestione delle iscrizioni.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class IscrizioneServiceImpl implements IscrizioneService {

    private final IscrizioneEdizioneRepository iscrizioneRepository;
    private final IscrizioneEdizioneMapper     iscrizioneMapper;

    /** {@inheritDoc} */
    @Override
    @Transactional
    public IscrizioneEdizioneResponse aggiornaStato(Long iscrizioneId,
                                                      AggiornaStatoIscrizioneRequest request) {
        IscrizioneEdizione iscrizione = iscrizioneRepository.findById(iscrizioneId)
                .orElseThrow(() -> new ResourceNotFoundException("IscrizioneEdizione", iscrizioneId));

        iscrizione.setStato(request.getStato());
        iscrizione.setDataFine(LocalDate.now());
        iscrizione.setMotivoFine(request.getMotivoFine());
        iscrizioneRepository.save(iscrizione);

        log.info("Stato iscrizione id={} aggiornato a {}", iscrizioneId, request.getStato());
        return iscrizioneMapper.toDto(iscrizione);
    }
}
