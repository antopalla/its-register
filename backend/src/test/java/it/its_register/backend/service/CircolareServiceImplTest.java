package it.its_register.backend.service;

import it.its_register.backend.dto.request.CircolareRequest;
import it.its_register.backend.dto.request.CircolareDestinatarioRequest;
import it.its_register.backend.dto.response.CircolareResponse;
import it.its_register.backend.event.CircolarePublicataEvent;
import it.its_register.backend.mapper.CircolareMapper;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.*;
import it.its_register.backend.service.definition.CurrentUserService;
import it.its_register.backend.service.impl.CircolareServiceImpl;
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
class CircolareServiceImplTest {

    @Mock private CircolareRepository            circolareRepository;
    @Mock private CircolareDestinatarioRepository destinatarioRepository;
    @Mock private UtenteRepository               utenteRepository;
    @Mock private EdizioneRepository             edizioneRepository;
    @Mock private CircolareMapper                circolareMapper;
    @Mock private CurrentUserService             currentUserService;
    @Mock private ApplicationEventPublisher      eventPublisher;

    @InjectMocks
    private CircolareServiceImpl circolareService;

    private Utente autore;

    @BeforeEach
    void setUp() {
        autore = new Utente();
        autore.setId(1L);
        autore.setEmail("tutor@test.it");
        autore.setUsername("tutor_test");
    }

    @Test
    @DisplayName("pubblica | TUTTI | evento pubblicato con lista utenti attivi")
    void testPubblica_DestinatarioTutti_ComportamentoAtteso() throws Exception {
        // setup
        when(currentUserService.getCurrentUserReference()).thenReturn(autore);
        when(circolareRepository.save(any())).thenAnswer(inv -> {
            Circolare c = inv.getArgument(0);
            c = Circolare.builder().id(1L).titolo("Test").build();
            return c;
        });
        when(destinatarioRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
        Utente u1 = new Utente(); u1.setId(10L); u1.setEmail("u1@test.it");
        Utente u2 = new Utente(); u2.setId(11L); u2.setEmail("u2@test.it");
        when(utenteRepository.findByAttivoTrue()).thenReturn(List.of(u1, u2));
        when(circolareMapper.toDto(any())).thenReturn(new CircolareResponse());

        CircolareDestinatarioRequest destReq = CircolareDestinatarioRequest.builder()
                .tipo(TipoDestinatario.TUTTI).build();
        CircolareRequest request = CircolareRequest.builder()
                .titolo("Test").corpo("Corpo").priorita(Priorita.NORMALE)
                .destinatari(List.of(destReq)).build();

        // call
        circolareService.pubblica(request);

        // assert — evento pubblicato con 2 destinatari
        ArgumentCaptor<CircolarePublicataEvent> captor =
                ArgumentCaptor.forClass(CircolarePublicataEvent.class);
        verify(eventPublisher).publishEvent(captor.capture());
        assertEquals(2, captor.getValue().getDestinatari().size());
    }

    @Test
    @DisplayName("pubblica | UTENTE specifico | evento con un solo destinatario")
    void testPubblica_DestinatarioUtente_ComportamentoAtteso() throws Exception {
        // setup
        when(currentUserService.getCurrentUserReference()).thenReturn(autore);
        when(circolareRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
        Utente dest = new Utente(); dest.setId(5L); dest.setEmail("dest@test.it");
        when(utenteRepository.findById(5L)).thenReturn(Optional.of(dest));
        when(destinatarioRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
        when(circolareMapper.toDto(any())).thenReturn(new CircolareResponse());

        CircolareDestinatarioRequest destReq = CircolareDestinatarioRequest.builder()
                .tipo(TipoDestinatario.UTENTE).utenteId(5L).build();
        CircolareRequest request = CircolareRequest.builder()
                .titolo("Test").corpo("Corpo").priorita(Priorita.NORMALE)
                .destinatari(List.of(destReq)).build();

        // call
        circolareService.pubblica(request);

        // assert
        ArgumentCaptor<CircolarePublicataEvent> captor =
                ArgumentCaptor.forClass(CircolarePublicataEvent.class);
        verify(eventPublisher).publishEvent(captor.capture());
        assertEquals(1, captor.getValue().getDestinatari().size());
        assertEquals(5L, captor.getValue().getDestinatari().get(0).getId());
    }

    @Test
    @DisplayName("pubblica | EDIZIONE | destinatari risolti come studenti")
    void testPubblica_DestinatarioEdizione_ComportamentoAtteso() throws Exception {
        // setup
        when(currentUserService.getCurrentUserReference()).thenReturn(autore);
        when(circolareRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
        Edizione edizione = Edizione.builder().id(3L).nome("Test").build();
        when(edizioneRepository.findById(3L)).thenReturn(Optional.of(edizione));
        when(destinatarioRepository.save(any())).thenAnswer(inv -> inv.getArgument(0));
        Studente s1 = new Studente(); s1.setId(20L);
        when(utenteRepository.findByAttivoTrue()).thenReturn(List.of(s1));
        when(circolareMapper.toDto(any())).thenReturn(new CircolareResponse());

        CircolareDestinatarioRequest destReq = CircolareDestinatarioRequest.builder()
                .tipo(TipoDestinatario.EDIZIONE).edizioneId(3L).build();
        CircolareRequest request = CircolareRequest.builder()
                .titolo("T").corpo("C").priorita(Priorita.NORMALE)
                .destinatari(List.of(destReq)).build();

        // call
        circolareService.pubblica(request);

        // assert — l'evento viene pubblicato
        verify(eventPublisher).publishEvent(any(CircolarePublicataEvent.class));
    }

    @Test
    @DisplayName("ottieniVisibili | delega al repository correttamente")
    void testOttieniVisibili_UtenteAutenticato_CircolariVisibiliRestituite() throws Exception {
        // setup
        when(currentUserService.getCurrentUserId()).thenReturn(1L);
        when(currentUserService.getCurrentUserRole()).thenReturn("TUTOR");
        when(circolareRepository.findVisibiliPerUtente(1L, "TUTOR", null)).thenReturn(List.of());
        when(circolareMapper.toDtoList(any())).thenReturn(List.of());

        // call
        List<CircolareResponse> result = circolareService.ottieniVisibili();

        // assert
        assertNotNull(result);
        verify(circolareRepository).findVisibiliPerUtente(1L, "TUTOR", null);
    }
}
