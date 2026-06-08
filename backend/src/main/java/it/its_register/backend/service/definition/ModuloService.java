package it.its_register.backend.service.definition;

import it.its_register.backend.dto.request.ModuloRequest;
import it.its_register.backend.dto.response.GateValutazioneResponse;
import it.its_register.backend.dto.response.ModuloResponse;
import it.its_register.backend.dto.response.ValutazioneAulaPreviewResponse;

import java.util.List;

/**
 * Servizio per la gestione dei moduli didattici.
 */
public interface ModuloService {

    /**
     * Restituisce tutti i moduli didattici.
     *
     * @return lista completa dei moduli
     */
    List<ModuloResponse> ottieniTutti();

    /**
     * Crea un nuovo modulo didattico.
     * Il campo {@code riutilizzabile} è sempre impostato a {@code true}
     * indipendentemente dal valore presente nella request.
     *
     * @param request i dati del modulo (nome, oreTotali, descrizione)
     * @return il DTO del modulo creato
     */
    ModuloResponse crea(ModuloRequest request);

    /**
     * Aggiorna i dati di un modulo esistente.
     * Il campo {@code riutilizzabile} è sempre impostato a {@code true}
     * indipendentemente dal valore presente nella request.
     *
     * @param id      l'ID del modulo
     * @param request i nuovi dati
     * @return il DTO aggiornato
     * @throws it.its_register.backend.exception.ResourceNotFoundException se il modulo non esiste
     */
    ModuloResponse aggiorna(Long id, ModuloRequest request);

    /**
     * Elimina un modulo didattico.
     *
     * @param id l'ID del modulo da eliminare
     * @throws it.its_register.backend.exception.ResourceNotFoundException se il modulo non esiste
     */
    void elimina(Long id);

    /**
     * Verifica il gate di completamento ore per l'apertura della scheda valutazione.
     * Il gate passa quando tutte le lezioni del modulo per l'edizione sono COMPLETATA
     * e la somma delle ore di quelle lezioni è >= oreTotali del modulo.
     *
     * @param moduloId   l'ID del modulo
     * @param edizioneId l'ID dell'edizione
     * @return DTO con sbloccata, oreCompletate, oreRichieste
     * @throws it.its_register.backend.exception.ResourceNotFoundException se il modulo non esiste
     */
    GateValutazioneResponse verificaGateValutazione(Long moduloId, Long edizioneId);

    /**
     * Restituisce l'anteprima della scheda valutazione aula per un modulo/edizione.
     * Per ogni studente ATTIVA iscritto all'edizione, recupera votoInItinere,
     * votoFinale e percentualePresenze. Calcola mediaVotoFinale e mediaPresenze.
     *
     * @param moduloId   l'ID del modulo
     * @param edizioneId l'ID dell'edizione
     * @return DTO con rows (lista studenti) e riepilogo (medie)
     * @throws it.its_register.backend.exception.ResourceNotFoundException se il modulo non esiste
     */
    ValutazioneAulaPreviewResponse ottieniAnteprimaAulaValutazione(Long moduloId, Long edizioneId);

    /**
     * Genera il PDF della scheda di valutazione per un singolo studente.
     * Include i voti (IN_ITINERE e FINALE), le note e la percentuale di presenze.
     *
     * @param moduloId   l'ID del modulo
     * @param edizioneId l'ID dell'edizione (usato per il calcolo presenze)
     * @param studenteId l'ID dello studente
     * @return i byte del PDF generato
     * @throws it.its_register.backend.exception.ResourceNotFoundException se il modulo o lo studente non esistono
     */
    byte[] generaSchedaStudentePdf(Long moduloId, Long edizioneId, Long studenteId);
}
