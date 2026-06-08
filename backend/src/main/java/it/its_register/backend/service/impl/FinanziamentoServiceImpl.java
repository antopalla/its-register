package it.its_register.backend.service.impl;

import it.its_register.backend.dto.request.FinanziamentoRequest;
import it.its_register.backend.dto.response.FinanziamentoResponse;
import it.its_register.backend.exception.ConflictException;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.mapper.FinanziamentoMapper;
import it.its_register.backend.model.Finanziamento;
import it.its_register.backend.repository.FinanziamentoRepository;
import it.its_register.backend.service.definition.FinanziamentoService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * Implementazione di {@link FinanziamentoService} per la gestione dei finanziamenti.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class FinanziamentoServiceImpl implements FinanziamentoService {

    private final FinanziamentoRepository finanziamentoRepository;
    private final FinanziamentoMapper     finanziamentoMapper;

    /** {@inheritDoc} */
    @Override
    public List<FinanziamentoResponse> ottieniTutti() {
        return finanziamentoMapper.toDtoList(finanziamentoRepository.findAll());
    }

    /** {@inheritDoc} */
    @Override
    @Transactional
    public FinanziamentoResponse crea(FinanziamentoRequest request) {
        if (finanziamentoRepository.existsByCodiceBando(request.getCodiceBando())) {
            throw new ConflictException("Finanziamento già presente con codice bando: " + request.getCodiceBando());
        }
        Finanziamento fin = Finanziamento.builder()
                .codiceBando(request.getCodiceBando())
                .anno(request.getAnno())
                .importo(request.getImporto())
                .ente(request.getEnte())
                .descrizione(request.getDescrizione())
                .build();
        finanziamentoRepository.save(fin);
        log.info("Finanziamento creato: codice={}", fin.getCodiceBando());
        return finanziamentoMapper.toDto(fin);
    }

    /** {@inheritDoc} */
    @Override
    @Transactional
    public FinanziamentoResponse aggiorna(Long id, FinanziamentoRequest request) {
        Finanziamento fin = finanziamentoRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Finanziamento", id));
        fin.setAnno(request.getAnno());
        fin.setImporto(request.getImporto());
        fin.setEnte(request.getEnte());
        fin.setDescrizione(request.getDescrizione());
        finanziamentoRepository.save(fin);
        return finanziamentoMapper.toDto(fin);
    }

    /** {@inheritDoc} */
    @Override
    @Transactional
    public void elimina(Long id) {
        if (!finanziamentoRepository.existsById(id)) {
            throw new ResourceNotFoundException("Finanziamento", id);
        }
        finanziamentoRepository.deleteById(id);
    }
}
