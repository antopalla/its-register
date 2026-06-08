package it.its_register.backend.service;

import it.its_register.backend.dto.request.VotoRequest;
import it.its_register.backend.dto.response.VotoResponse;
import it.its_register.backend.event.VotoPubblicatoEvent;
import it.its_register.backend.exception.ForbiddenException;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.mapper.VotoMapper;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.*;
import it.its_register.backend.service.definition.CurrentUserService;
import it.its_register.backend.service.impl.VotoServiceImpl;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.ArgumentCaptor;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.context.ApplicationEventPublisher;

import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class VotoServiceImplTest {

    @Mock private VotoRepository    votoRepository;
    @Mock private UtenteRepository  utenteRepository;
    @Mock private ModuloRepository  moduloRepository;
    @Mock private VotoMapper        votoMapper;
    @Mock private ApplicationEventPublisher eventPublisher;
    @Mock private DocenteModuloRepository docenteModuloRepository;
    @Mock private IscrizioneEdizioneRepository iscrizioneRepository;
    @Mock private CurrentUserService currentUserService;

    @InjectMocks
    private VotoServiceImpl votoService;

    private Studente studente;
    private Modulo   modulo;

    @BeforeEach
    void setUp() {
        studente = new Studente();
        studente.setId(1L);
        studente.setNome("Mario");

        modulo = Modulo.builder().id(10L).nome("Java 21").oreTotali(40).build();
    }

    @Test
    @DisplayName("inserisci | voto salvato e VotoPubblicatoEvent pubblicato")
    void testInserisci_EventoPubblicato_ComportamentoAtteso() throws Exception {
        // setup
        when(currentUserService.getCurrentUserId()).thenReturn(42L);
        when(utenteRepository.findById(1L)).thenReturn(Optional.of(studente));
        when(moduloRepository.findById(10L)).thenReturn(Optional.of(modulo));
        when(docenteModuloRepository.findEdizioneIdsByDocenteIdAndModuloId(42L, 10L))
                .thenReturn(List.of(3L));
        when(iscrizioneRepository.existsByStudenteIdAndEdizioneId(1L, 3L)).thenReturn(true);
        when(votoRepository.save(any(Voto.class))).thenAnswer(inv -> inv.getArgument(0));
        when(votoMapper.toDto(any(Voto.class))).thenReturn(new VotoResponse());

        VotoRequest request = VotoRequest.builder()
                .studenteId(1L).moduloId(10L).valore(8.5).tipo(TipoVoto.IN_ITINERE).build();

        // call
        votoService.inserisci(request);

        // assert — verifica che l'evento sia stato pubblicato con studente e voto corretti
        ArgumentCaptor<VotoPubblicatoEvent> captor = ArgumentCaptor.forClass(VotoPubblicatoEvent.class);
        verify(eventPublisher).publishEvent(captor.capture());
        assertEquals(studente, captor.getValue().getStudente());
        assertEquals(8.5, captor.getValue().getVoto().getValore());
    }

    @Test
    @DisplayName("inserisci | studente non trovato lancia ResourceNotFoundException")
    void testInserisci_StudenteNonTrovato_LanciaResourceNotFoundException() {
        // setup
        when(currentUserService.getCurrentUserId()).thenReturn(42L);
        when(utenteRepository.findById(99L)).thenReturn(Optional.empty());

        // call + assert
        assertThrows(ResourceNotFoundException.class,
                () -> votoService.inserisci(VotoRequest.builder()
                        .studenteId(99L).moduloId(10L).valore(7.0).tipo(TipoVoto.FINALE).build()));
        verify(eventPublisher, never()).publishEvent(any());
    }

    @Test
    @DisplayName("inserisci | studente fuori dall'edizione assegnata al docente → ForbiddenException")
    void testInserisci_StudenteFuoriScope_Forbidden() {
        when(currentUserService.getCurrentUserId()).thenReturn(42L);
        when(utenteRepository.findById(1L)).thenReturn(Optional.of(studente));
        when(moduloRepository.findById(10L)).thenReturn(Optional.of(modulo));
        when(docenteModuloRepository.findEdizioneIdsByDocenteIdAndModuloId(42L, 10L))
                .thenReturn(List.of(3L));
        when(iscrizioneRepository.existsByStudenteIdAndEdizioneId(1L, 3L)).thenReturn(false);

        assertThrows(ForbiddenException.class,
                () -> votoService.inserisci(VotoRequest.builder()
                        .studenteId(1L).moduloId(10L).valore(6.0).tipo(TipoVoto.FINALE).build()));
        verify(votoRepository, never()).save(any());
    }

    @Test
    @DisplayName("ottieniPerStudente | DOCENTE riceve solo i voti visibili nel proprio scope")
    void testOttieniPerStudente_DocenteFiltrato_ListaModuliDocenteRestituita() {
        when(currentUserService.getCurrentUserRole()).thenReturn("DOCENTE");
        when(currentUserService.getCurrentUserId()).thenReturn(42L);
        when(votoRepository.findVisibleByStudenteIdAndDocenteId(1L, 42L))
                .thenReturn(List.of(Voto.builder().id(55L).build()));
        when(votoMapper.toDtoList(any())).thenReturn(List.of(new VotoResponse()));

        List<VotoResponse> result = votoService.ottieniPerStudente(1L);

        assertEquals(1, result.size());
        verify(votoRepository).findVisibleByStudenteIdAndDocenteId(1L, 42L);
        verify(votoRepository, never()).findByStudenteId(any());
    }

    @Test
    @DisplayName("ottieniPerStudente | STUDENTE riceve i propri voti completi")
    void testOttieniPerStudente_StudentePropriVoti_ComportamentoAtteso() {
        when(currentUserService.getCurrentUserRole()).thenReturn("STUDENTE");
        when(votoRepository.findByStudenteId(1L))
                .thenReturn(List.of(Voto.builder().id(77L).build()));
        when(votoMapper.toDtoList(any())).thenReturn(List.of(new VotoResponse()));

        List<VotoResponse> result = votoService.ottieniPerStudente(1L);

        assertEquals(1, result.size());
        verify(votoRepository).findByStudenteId(1L);
        verify(votoRepository, never()).findVisibleByStudenteIdAndDocenteId(any(), any());
    }
}
