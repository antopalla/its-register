package it.its_register.backend.service.impl;

import it.its_register.backend.dto.request.ExportRequest;
import it.its_register.backend.dto.response.ExportFileResult;
import it.its_register.backend.dto.response.ExportJobResponse;
import it.its_register.backend.dto.response.ExportJobStatusResponse;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.exception.ValidationException;
import it.its_register.backend.mapper.ExportJobMapper;
import it.its_register.backend.model.ExportJob;
import it.its_register.backend.model.StatoExport;
import it.its_register.backend.pattern.command.CommandFactory;
import it.its_register.backend.pattern.command.ExportCommand;
import it.its_register.backend.pattern.command.ExportQueue;
import it.its_register.backend.repository.ExportJobRepository;
import it.its_register.backend.service.definition.CurrentUserService;
import it.its_register.backend.service.definition.ExportService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.core.io.FileSystemResource;
import org.springframework.core.io.Resource;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.nio.file.Files;
import java.nio.file.Paths;
import java.time.LocalDateTime;
import java.util.UUID;

/**
 * Implementazione di {@link ExportService} per la gestione degli export asincroni.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class ExportServiceImpl implements ExportService {

    private final ExportJobRepository exportJobRepository;
    private final CommandFactory commandFactory;
    private final ExportQueue         exportQueue;
    private final ExportJobMapper     exportJobMapper;
    private final CurrentUserService  currentUserService;

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional
    public ExportJobResponse avvia(ExportRequest request) {
        ExportJob job = ExportJob.builder()
                .id(UUID.randomUUID().toString())
                .tipo(request.getTipo())
                .stato(StatoExport.PENDING)
                .dataRichiesta(LocalDateTime.now())
                .richiedente(currentUserService.getCurrentUserReference())
                .build();
        exportJobRepository.save(job);

        // Crea il Command e lo accoda — il thread HTTP ritorna subito
        ExportCommand command = commandFactory.create(request, job.getId());
        try {
            exportQueue.put(command);
        } catch (InterruptedException e) {
            Thread.currentThread().interrupt();
            throw new RuntimeException("Export job interrotto durante l'accodamento: " + job.getId(), e);
        }

        log.info("Export job avviato: id={}, tipo={}", job.getId(), job.getTipo());
        return exportJobMapper.toResponse(job);
    }

    /**
     * {@inheritDoc}
     */
    @Override
    public ExportJobStatusResponse stato(String jobId) {
        ExportJob job = exportJobRepository.findById(jobId)
                .orElseThrow(() -> new ResourceNotFoundException("ExportJob", jobId));
        return exportJobMapper.toStatusResponse(job);
    }

    /**
     * {@inheritDoc}
     */
    @Override
    public ExportFileResult download(String jobId) {
        ExportJob job = exportJobRepository.findById(jobId)
                .orElseThrow(() -> new ResourceNotFoundException("ExportJob", jobId));

        if (job.getStato() != StatoExport.DONE) {
            throw new ValidationException("Il job " + jobId + " non è ancora completato (stato: " + job.getStato() + ")");
        }

        if (job.getPathFile() == null || !Files.exists(Paths.get(job.getPathFile()))) {
            throw new ResourceNotFoundException("File export", jobId);
        }

        Resource resource = new FileSystemResource(job.getPathFile());
        String nomeFile   = "export_" + job.getTipo().name().toLowerCase() + "_" + jobId + ".xlsx";

        return new ExportFileResult(nomeFile, "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet", resource);
    }
}
