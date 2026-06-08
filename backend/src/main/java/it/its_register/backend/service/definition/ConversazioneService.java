package it.its_register.backend.service.definition;

import it.its_register.backend.dto.request.ConversazioneRequest;
import it.its_register.backend.dto.request.PartecipanteRequest;
import it.its_register.backend.dto.response.ConversazioneResponse;
import it.its_register.backend.model.Studente;
import it.its_register.backend.model.TutorAziendale;

import java.util.List;

/**
 * Servizio per la gestione delle conversazioni.
 */
public interface ConversazioneService {

    /**
     * Restituisce le conversazioni a cui l'utente autenticato partecipa.
     *
     * @return lista delle conversazioni (dirette e di gruppo)
     */
    List<ConversazioneResponse> ottieniMie();

    /**
     * Crea una nuova conversazione (diretta o di gruppo) con i partecipanti indicati.
     *
     * @param request dati della conversazione (tipo, partecipanti, nome se gruppo)
     * @return il DTO della conversazione creata
     */
    ConversazioneResponse crea(ConversazioneRequest request);

    /**
     * Aggiunge un partecipante a una conversazione di gruppo esistente.
     *
     * @param conversazioneId l'ID della conversazione
     * @param request         l'utente da aggiungere
     * @return il DTO della conversazione aggiornata
     * @throws it.its_register.backend.exception.ResourceNotFoundException se la conversazione non esiste
     */
    ConversazioneResponse aggiungiPartecipante(Long conversazioneId,
                                               PartecipanteRequest request);

    /**
     * Elimina una conversazione DIRETTA. Solo i partecipanti possono eliminarla.
     * Le chat GRUPPO non sono eliminabili manualmente.
     *
     * @param id l'ID della conversazione
     * @throws it.its_register.backend.exception.ResourceNotFoundException se la conversazione non esiste
     * @throws it.its_register.backend.exception.ForbiddenException se l'utente non è partecipante
     * @throws it.its_register.backend.exception.ValidationException se il tipo è GRUPPO
     */
    void elimina(Long id);

    /**
     * Crea o aggiorna la chat GRUPPO di stage per il TUTOR_AZ. Se conversazioneStage è null,
     * crea chat e imposta la FK. Se esiste già, aggiunge solo lo studente come MEMBRO.
     * NON usa SecurityContext — riceve le entità direttamente.
     *
     * @param tutorAz il tutor aziendale (entità managed JPA)
     * @param studente lo studente da aggiungere come MEMBRO
     */
    void creaOAggiungiAStageGruppo(TutorAziendale tutorAz, Studente studente);

    /**
     * Rimuove lo studente dalla chat stage del TUTOR_AZ. Se dopo la rimozione il TUTOR_AZ è
     * l'unico rimasto (0 MEMBRO), elimina l'intera conversazione in cascade e resetta la FK.
     *
     * @param tutorAz il tutor aziendale (entità managed JPA)
     * @param studente lo studente da rimuovere
     */
    void rimuoviDaStageGruppo(TutorAziendale tutorAz, Studente studente);
}
