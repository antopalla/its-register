package it.its_register.backend.service.definition;

import it.its_register.backend.dto.response.DocumentoResponse;
import org.springframework.web.multipart.MultipartFile;

import java.util.List;

/**
 * Servizio per upload e download dei documenti.
 */
public interface DocumentoService {

    /**
     * Upload asincrono con scrittura atomica (.tmp → rename).
     * Aggiorna stato UPLOADING → DISPONIBILE al completamento.
     *
     * @param file      il file da caricare
     * @param lezioneId id della lezione (null se allegato a modulo)
     * @param moduloId  id del modulo (null se allegato a lezione)
     * @return il DTO del documento creato
     */
    DocumentoResponse upload(MultipartFile file, Long lezioneId, Long moduloId);

    /**
     * Download con semaforo (max 5 download paralleli per file).
     *
     * @param documentoId l'ID del documento
     * @return il percorso del file su filesystem
     */
    String download(Long documentoId);

    /**
     * Elimina un documento e il file associato dal filesystem, se presente.
     *
     * @param documentoId l'ID del documento
     */
    void elimina(Long documentoId);

    /**
     * Restituisce i documenti allegati a una lezione.
     *
     * @param lezioneId l'ID della lezione
     * @return lista dei documenti caricati per quella lezione
     */
    List<DocumentoResponse> ottieniPerLezione(Long lezioneId);

    /**
     * Restituisce i soli documenti in stato DISPONIBILE allegati a una lezione.
     * Usato dal STUDENTE per visualizzare i materiali scaricabili.
     *
     * @param lezioneId l'ID della lezione
     * @return lista dei documenti disponibili per quella lezione
     */
    List<DocumentoResponse> ottieniMaterialiLezione(Long lezioneId);

    /**
     * Restituisce i documenti allegati a un modulo (materiale didattico).
     *
     * @param moduloId l'ID del modulo
     * @return lista dei documenti disponibili
     */
    List<DocumentoResponse> ottieniPerModulo(Long moduloId);
}
