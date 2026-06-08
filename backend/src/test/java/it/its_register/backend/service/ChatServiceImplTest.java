package it.its_register.backend.service;

import it.its_register.backend.dto.request.MessageRequest;
import it.its_register.backend.dto.request.StoricoRequest;
import it.its_register.backend.dto.response.MessageResponse;
import it.its_register.backend.dto.response.StoricoResponse;
import it.its_register.backend.exception.ForbiddenException;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.mapper.MessaggioMapper;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.*;
import it.its_register.backend.service.impl.ChatServiceImpl;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.messaging.simp.SimpMessagingTemplate;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
@org.mockito.junit.jupiter.MockitoSettings(strictness = org.mockito.quality.Strictness.LENIENT)
class ChatServiceImplTest {

    @Mock private MessaggioRepository             messaggioRepository;
    @Mock private ConversazioneRepository         conversazioneRepository;
    @Mock private ConversazionePartecipanteRepository partecipanteRepository;
    @Mock private NotificaRepository              notificaRepository;
    @Mock private UtenteRepository                utenteRepository;
    @Mock private MessaggioMapper                 messaggioMapper;
    @Mock private SimpMessagingTemplate           messagingTemplate;

    @InjectMocks
    private ChatServiceImpl chatService;

    private Conversazione conversazione;
    private Tutor mittente;

    @BeforeEach
    void setUp() {
        conversazione = Conversazione.builder()
                .id(1L).tipo(TipoConversazione.DIRETTA)
                .build();

        mittente = new Tutor();
        mittente.setId(10L);
        mittente.setUsername("tutor_test");
        mittente.setEmail("tutor@test.it");
        mittente.setNome("Tutor");
    }

    @Test
    @DisplayName("inviaMessaggio | messaggio persistito e broadcast inviato")
    void testInviaMessaggio_Success_OperazioneRiuscita() throws Exception {
        // setup
        when(conversazioneRepository.findById(1L)).thenReturn(Optional.of(conversazione));
        when(utenteRepository.findByUsername("tutor_test")).thenReturn(Optional.of(mittente));
        when(partecipanteRepository.existsByConversazioneIdAndUtenteId(1L, 10L)).thenReturn(true);
        Messaggio msg = Messaggio.builder().id(1L).testo("Ciao").timestamp(LocalDateTime.now()).build();
        when(messaggioRepository.save(any())).thenReturn(msg);
        MessageResponse resp = new MessageResponse(1L, 1L, 10L, "tutor", "Ciao", java.time.LocalDateTime.now().toString(), false);
        when(messaggioMapper.toDto(any(Messaggio.class))).thenReturn(resp);
        // conversazione con nessun partecipante per notifiche
        conversazione = Conversazione.builder().id(1L).tipo(TipoConversazione.DIRETTA)
                .build();
        when(conversazioneRepository.findById(1L)).thenReturn(Optional.of(conversazione));

        // call
        MessageResponse result = chatService.inviaMessaggio(
                new MessageRequest(1L, "Ciao"), "tutor_test");

        // assert
        assertNotNull(result);
        verify(messaggioRepository).save(any());
        verify(messagingTemplate).convertAndSend(eq("/topic/chat/1"), any(MessageResponse.class));
    }

    @Test
    @DisplayName("inviaMessaggio | mittente non partecipante lancia ForbiddenException")
    void testInviaMessaggio_NonPartecipante_LanciaForbiddenException() {
        // setup — mittente ha username "altro_test"
        Tutor altro = new Tutor();
        altro.setId(10L);
        altro.setUsername("altro_test");
        when(conversazioneRepository.findById(1L)).thenReturn(Optional.of(conversazione));
        when(utenteRepository.findByUsername("altro_test")).thenReturn(Optional.of(altro));
        when(partecipanteRepository.existsByConversazioneIdAndUtenteId(1L, 10L)).thenReturn(false);

        // call + assert
        assertThrows(ForbiddenException.class,
                () -> chatService.inviaMessaggio(new MessageRequest(1L, "Ciao"), "altro_test"));
    }

    @Test
    @DisplayName("inviaMessaggio | conversazione non trovata lancia ResourceNotFoundException")
    void testInviaMessaggio_ConversazioneNonTrovata_LanciaResourceNotFoundException() {
        // setup
        when(conversazioneRepository.findById(99L)).thenReturn(Optional.empty());

        // call + assert
        assertThrows(ResourceNotFoundException.class,
                () -> chatService.inviaMessaggio(new MessageRequest(99L, "test"), "u@test.it"));
    }

    @Test
    @DisplayName("storico | recupera messaggi dopo ultimoMessaggioId")
    void testStorico_ConUltimoId_MessaggiInclusCorrettamente() throws Exception {
        // setup
        when(conversazioneRepository.findById(1L)).thenReturn(Optional.of(conversazione));
        when(utenteRepository.findByUsername("tutor_test")).thenReturn(Optional.of(mittente));
        when(partecipanteRepository.existsByConversazioneIdAndUtenteId(1L, 10L)).thenReturn(true);
        when(messaggioRepository.findByConversazioneIdAndIdGreaterThanOrderByTimestampAsc(1L, 5L))
                .thenReturn(List.of());
        when(messaggioMapper.toDtoList(any())).thenReturn(List.of());

        // call
        StoricoResponse result = chatService.storico(
                new StoricoRequest(1L, 5L), "tutor_test");

        // assert
        assertNotNull(result);
        assertEquals(1L, result.conversazioneId());
        verify(messaggioRepository).findByConversazioneIdAndIdGreaterThanOrderByTimestampAsc(1L, 5L);
    }

    @Test
    @DisplayName("inviaMessaggio | partecipante offline riceve notifica NUOVO_MESSAGGIO")
    void testInvia_DestinatarioOffline_CreaNotificaPerDestinatario() {
        // setup: conversazione con un partecipante offline (diverso dal mittente)
        Studente destinatario = new Studente();
        destinatario.setId(20L);
        destinatario.setUsername("studente_test");
        destinatario.setEmail("studente@test.it");
        destinatario.setNome("Studente");

        ConversazionePartecipante participanteMittente = ConversazionePartecipante.builder()
                .utente(mittente)
                .dataUscita(null)
                .build();
        ConversazionePartecipante participanteDestinatario = ConversazionePartecipante.builder()
                .utente(destinatario)
                .dataUscita(null)
                .build();

        Conversazione convConPartecipanti = Conversazione.builder()
                .id(1L)
                .tipo(TipoConversazione.DIRETTA)
                .partecipanti(List.of(participanteMittente, participanteDestinatario))
                .build();

        when(conversazioneRepository.findById(1L)).thenReturn(Optional.of(convConPartecipanti));
        when(utenteRepository.findByUsername("tutor_test")).thenReturn(Optional.of(mittente));
        when(partecipanteRepository.existsByConversazioneIdAndUtenteId(1L, 10L)).thenReturn(true);

        Messaggio msg = Messaggio.builder().id(1L).testo("Ciao").timestamp(LocalDateTime.now()).build();
        when(messaggioRepository.save(any())).thenReturn(msg);
        MessageResponse resp = new MessageResponse(1L, 1L, 10L, "tutor", "Ciao", LocalDateTime.now().toString(), false);
        when(messaggioMapper.toDto(any(Messaggio.class))).thenReturn(resp);

        // call
        chatService.inviaMessaggio(new MessageRequest(1L, "Ciao"), "tutor_test");

        // assert: notifica creata per il destinatario (non per il mittente)
        verify(notificaRepository).save(argThat(n ->
                n.getTipo() == TipoNotifica.NUOVO_MESSAGGIO &&
                n.getDestinatario().getId().equals(20L)));
    }

    @Test
    @DisplayName("storico | storico con ultimoMessaggioId=null usa top 50")
    void testStorico_SenzaUltimoId_UsaTop50() {
        // setup: nessun ultimoMessaggioId, viene usato il percorso findTop50
        StoricoRequest request = new StoricoRequest(1L, null);

        when(conversazioneRepository.findById(1L)).thenReturn(Optional.of(conversazione));
        when(utenteRepository.findByUsername("tutor_test")).thenReturn(Optional.of(mittente));
        when(partecipanteRepository.existsByConversazioneIdAndUtenteId(1L, 10L)).thenReturn(true);

        Messaggio msg = Messaggio.builder().id(5L).testo("Ciao").timestamp(LocalDateTime.now()).build();
        when(messaggioRepository.findTop50ByConversazioneIdOrderByTimestampAsc(1L))
                .thenReturn(List.of(msg));
        MessageResponse resp = new MessageResponse(5L, 1L, 10L, "tutor", "Ciao", LocalDateTime.now().toString(), false);
        when(messaggioMapper.toDtoList(any())).thenReturn(List.of(resp));

        // call
        StoricoResponse result = chatService.storico(request, "tutor_test");

        // assert: findTop50 richiamato, la risposta contiene i messaggi
        assertNotNull(result);
        assertEquals(1L, result.conversazioneId());
        assertNotNull(result.messaggi());
        verify(messaggioRepository).findTop50ByConversazioneIdOrderByTimestampAsc(1L);
    }
}
