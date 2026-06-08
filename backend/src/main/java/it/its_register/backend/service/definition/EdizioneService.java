package it.its_register.backend.service.definition;

import it.its_register.backend.dto.request.AggiornaMontOreRequest;
import it.its_register.backend.dto.request.DocenteModuloRequest;
import it.its_register.backend.dto.request.EdizioneRequest;
import it.its_register.backend.dto.request.IscrizioneRequest;
import it.its_register.backend.dto.response.DocenteConTotaleOreResponse;
import it.its_register.backend.dto.response.DocenteModuloResponse;
import it.its_register.backend.dto.response.EdizioneResponse;
import it.its_register.backend.dto.response.IscrizioneEdizioneResponse;
import it.its_register.backend.dto.response.ModuloResponse;
import it.its_register.backend.dto.response.UtenteResponse;

import java.util.List;

/**
 * Servizio per la gestione delle edizioni del corso.
 */
public interface EdizioneService {

    /**
     * Restituisce tutte le edizioni del corso.
     *
     * @return lista completa delle edizioni
     */
    List<EdizioneResponse> ottieniTutte();

    /**
     * Crea una nuova edizione del corso.
     *
     * @param request i dati dell'edizione (nome, annoAccademico, date)
     * @return il DTO dell'edizione creata
     */
    EdizioneResponse crea(EdizioneRequest request);

    /**
     * Aggiorna i dati di un'edizione esistente.
     *
     * @param id      l'ID dell'edizione
     * @param request i nuovi dati
     * @return il DTO aggiornato
     * @throws it.its_register.backend.exception.ResourceNotFoundException se l'edizione non esiste
     */
    EdizioneResponse aggiorna(Long id, EdizioneRequest request);

    /**
     * Elimina un'edizione (solo se senza studenti iscritti).
     *
     * @param id l'ID dell'edizione da eliminare
     * @throws it.its_register.backend.exception.ResourceNotFoundException se l'edizione non esiste
     */
    void elimina(Long id);

    /**
     * Iscrive uno studente a un'edizione (crea IscrizioneEdizione ATTIVA).
     *
     * @throws it.its_register.backend.exception.ConflictException se lo studente è già iscritto
     */
    IscrizioneEdizioneResponse iscriviStudente(Long edizioneId, IscrizioneRequest request);

    /**
     * Assegna un docente a un modulo nell'edizione (crea DocenteModulo).
     */
    DocenteModuloResponse assegnaDocente(Long edizioneId, DocenteModuloRequest request);

    /**
     * Restituisce i moduli associati all'edizione tramite DocenteModulo.
     */
    List<ModuloResponse> ottieniModuli(Long edizioneId);

    /**
     * Restituisce tutte le iscrizioni di un'edizione.
     */
    List<IscrizioneEdizioneResponse> ottieniIscrizioni(Long edizioneId);

    /**
     * Restituisce tutte le assegnazioni docente-modulo dell'edizione.
     * Usato nel tab Panoramica della schermata dettaglio edizione.
     *
     * @param edizioneId l'ID dell'edizione
     * @return lista di DocenteModuloResponse con docente, modulo e ore assegnate
     * @throws it.its_register.backend.exception.ResourceNotFoundException se l'edizione non esiste
     */
    List<DocenteModuloResponse> ottieniAssignments(Long edizioneId);

    /**
     * Aggiorna le ore assegnate per un'assegnazione docente-modulo.
     * Usato dalla form modifica ore nel tab Panoramica.
     *
     * @param edizioneId   l'ID dell'edizione (per sicurezza scoping)
     * @param assignmentId l'ID dell'assegnazione DocenteModulo
     * @param request      il nuovo valore ore_assegnate (1–999)
     * @return il DTO aggiornato
     * @throws it.its_register.backend.exception.ResourceNotFoundException se l'assegnazione non esiste nell'edizione
     */
    DocenteModuloResponse aggiornaOreAssegnate(Long edizioneId, Long assignmentId, AggiornaMontOreRequest request);

    /**
     * Restituisce gli studenti iscritti attivamente all'edizione.
     * Usato nel tab Studenti della schermata dettaglio edizione.
     *
     * @param edizioneId l'ID dell'edizione
     * @return lista di UtenteResponse con i dati degli studenti iscritti con stato ATTIVA
     * @throws it.its_register.backend.exception.ResourceNotFoundException se l'edizione non esiste
     */
    List<UtenteResponse> ottieniStudentiEdizione(Long edizioneId);

    /**
     * Restituisce i docenti assegnati all'edizione con il totale delle ore assegnate.
     * Un docente appare una sola volta, con la somma di tutte le sue ore per questa edizione.
     * Usato nel tab Docenti della schermata dettaglio edizione (TCHR-01).
     *
     * @param edizioneId l'ID dell'edizione
     * @return lista di DocenteConTotaleOreResponse, una voce per docente distinto
     * @throws it.its_register.backend.exception.ResourceNotFoundException se l'edizione non esiste
     */
    List<DocenteConTotaleOreResponse> ottieniDocentiConOre(Long edizioneId);
}
