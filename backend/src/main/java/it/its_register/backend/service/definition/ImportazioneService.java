package it.its_register.backend.service.definition;

import it.its_register.backend.dto.response.ImportResultResponse;
import org.springframework.lang.Nullable;
import org.springframework.web.multipart.MultipartFile;

/**
 * Servizio per l'importazione massiva di utenti dai template siciliafse1420.
 */
public interface ImportazioneService {

    /**
     * Importa utenti dal file XLSX siciliafse1420.
     * Rileva automaticamente il tipo di template dal nome del primo foglio.
     *
     * @param file       il file XLSX (Elenco Personale o Elenco Partecipanti)
     * @param edizioneId ID edizione — obbligatorio per Partecipanti, ignorato per Personale
     * @return riepilogo import con totale, importati, errori e avvertimenti
     * @throws it.its_register.backend.exception.ValidationException se il formato non è riconosciuto
     *         o se edizioneId è assente per Partecipanti
     */
    ImportResultResponse importa(MultipartFile file, @Nullable Long edizioneId);
}
