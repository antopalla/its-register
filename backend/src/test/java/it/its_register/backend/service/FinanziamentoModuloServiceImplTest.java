package it.its_register.backend.service;

import it.its_register.backend.dto.request.FinanziamentoRequest;
import it.its_register.backend.dto.request.ModuloRequest;
import it.its_register.backend.dto.response.FinanziamentoResponse;
import it.its_register.backend.dto.response.ModuloResponse;
import it.its_register.backend.exception.ConflictException;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.mapper.FinanziamentoMapper;
import it.its_register.backend.mapper.ModuloMapper;
import it.its_register.backend.model.EnteFinanziamento;
import it.its_register.backend.model.Finanziamento;
import it.its_register.backend.model.Modulo;
import it.its_register.backend.repository.FinanziamentoRepository;
import it.its_register.backend.repository.ModuloRepository;
import it.its_register.backend.service.impl.FinanziamentoServiceImpl;
import it.its_register.backend.service.impl.ModuloServiceImpl;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class FinanziamentoModuloServiceImplTest {

    @Mock private FinanziamentoRepository finanziamentoRepository;
    @Mock private FinanziamentoMapper     finanziamentoMapper;
    @InjectMocks private FinanziamentoServiceImpl finanziamentoService;

    @Mock private ModuloRepository moduloRepository;
    @Mock private ModuloMapper     moduloMapper;
    @InjectMocks private ModuloServiceImpl moduloService;

    // ===== FinanziamentoService =====

    @Test @DisplayName("Finanziamento.ottieniTutti")
    void testFinanziamento_OttieniTutti_ComportamentoAtteso() {
        when(finanziamentoRepository.findAll()).thenReturn(List.of());
        when(finanziamentoMapper.toDtoList(any())).thenReturn(List.of());
        assertNotNull(finanziamentoService.ottieniTutti());
    }

    @Test @DisplayName("Finanziamento.crea | codice bando duplicato lancia ConflictException")
    void testFinanziamento_Duplicato_LanciaConflictException() {
        when(finanziamentoRepository.existsByCodiceBando("FSE-001")).thenReturn(true);
        assertThrows(ConflictException.class, () ->
                finanziamentoService.crea(FinanziamentoRequest.builder()
                        .codiceBando("FSE-001").anno(2024).ente(EnteFinanziamento.FSE).build()));
    }

    @Test @DisplayName("Finanziamento.crea | successo")
    void testFinanziamento_Crea_ComportamentoAtteso() throws Exception {
        when(finanziamentoRepository.existsByCodiceBando(any())).thenReturn(false);
        when(finanziamentoRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
        when(finanziamentoMapper.toDto(any())).thenReturn(new FinanziamentoResponse());
        assertNotNull(finanziamentoService.crea(FinanziamentoRequest.builder()
                .codiceBando("NEW-001").anno(2024).ente(EnteFinanziamento.PNRR).build()));
    }

    @Test @DisplayName("Finanziamento.aggiorna | non trovato lancia ResourceNotFoundException")
    void testFinanziamento_AggiornaNotFound_LanciaResourceNotFoundException() {
        when(finanziamentoRepository.findById(99L)).thenReturn(Optional.empty());
        assertThrows(ResourceNotFoundException.class, () ->
                finanziamentoService.aggiorna(99L, new FinanziamentoRequest()));
    }

    @Test @DisplayName("Finanziamento.aggiorna | successo")
    void testFinanziamento_Aggiorna_ComportamentoAtteso() throws Exception {
        Finanziamento fin = Finanziamento.builder().id(1L).build();
        when(finanziamentoRepository.findById(1L)).thenReturn(Optional.of(fin));
        when(finanziamentoRepository.save(fin)).thenReturn(fin);
        when(finanziamentoMapper.toDto(fin)).thenReturn(new FinanziamentoResponse());
        assertNotNull(finanziamentoService.aggiorna(1L, FinanziamentoRequest.builder()
                .anno(2024).ente(EnteFinanziamento.FSE).build()));
    }

    @Test @DisplayName("Finanziamento.elimina | non trovato lancia ResourceNotFoundException")
    void testFinanziamento_EliminaNotFound_LanciaResourceNotFoundException() {
        when(finanziamentoRepository.existsById(99L)).thenReturn(false);
        assertThrows(ResourceNotFoundException.class, () -> finanziamentoService.elimina(99L));
    }

    @Test @DisplayName("Finanziamento.elimina | successo")
    void testFinanziamento_Elimina_EliminazioneRiuscita() {
        when(finanziamentoRepository.existsById(1L)).thenReturn(true);
        doNothing().when(finanziamentoRepository).deleteById(1L);
        assertDoesNotThrow(() -> finanziamentoService.elimina(1L));
    }

    // ===== ModuloService =====

    @Test @DisplayName("Modulo.ottieniTutti")
    void testModulo_OttieniTutti_ComportamentoAtteso() {
        when(moduloRepository.findAll()).thenReturn(List.of());
        when(moduloMapper.toDtoList(any())).thenReturn(List.of());
        assertNotNull(moduloService.ottieniTutti());
    }

    @Test @DisplayName("Modulo.crea | successo")
    void testModulo_Crea_ComportamentoAtteso() throws Exception {
        when(moduloRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
        when(moduloMapper.toDto(any())).thenReturn(new ModuloResponse());
        assertNotNull(moduloService.crea(ModuloRequest.builder()
                .nome("Java").oreTotali(40).build()));
    }

    @Test @DisplayName("Modulo.aggiorna | successo")
    void testModulo_Aggiorna_ComportamentoAtteso() throws Exception {
        Modulo m = Modulo.builder().id(1L).nome("Java").oreTotali(40).build();
        when(moduloRepository.findById(1L)).thenReturn(Optional.of(m));
        when(moduloRepository.save(m)).thenReturn(m);
        when(moduloMapper.toDto(m)).thenReturn(new ModuloResponse());
        assertNotNull(moduloService.aggiorna(1L, ModuloRequest.builder()
                .nome("Java 21").oreTotali(50).build()));
    }

    @Test @DisplayName("Modulo.elimina | non trovato lancia ResourceNotFoundException")
    void testModulo_EliminaNotFound_LanciaResourceNotFoundException() {
        when(moduloRepository.existsById(99L)).thenReturn(false);
        assertThrows(ResourceNotFoundException.class, () -> moduloService.elimina(99L));
    }
}
