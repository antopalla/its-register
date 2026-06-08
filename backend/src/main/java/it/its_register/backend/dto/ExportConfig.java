package it.its_register.backend.dto;

import java.util.Locale;

/**
 * Parametri di configurazione passati da ogni {@link it.its_register.backend.pattern.command.ExportCommand}
 * alla sua {@link it.its_register.backend.pattern.strategy.ExportStrategy}.
 * <p>
 * Contiene i metadati dell'istituto e del periodo necessari per costruire
 * le intestazioni e i footer dei file XLSX siciliafse1420.
 * </p>
 *
 * @param nomeIstituto     nome dell'istituto da inserire nelle intestazioni
 * @param edizioneId       id dell'edizione di riferimento
 * @param nomeEdizione     nome dell'edizione per le intestazioni
 * @param mese             mese di riferimento (1-12), usato per PRESENZE_MENSILI
 * @param anno             anno di riferimento
 * @param locale           locale per la formattazione di date e numeri
 * @param intestazione     eventuale intestazione aggiuntiva libera
 * @param metadatiIstituto codice fiscale / partita IVA dell'istituto
 * @param nomeFinanziamento nome del finanziamento associato all'edizione (descrizione o codiceBando);
 *                          stringa vuota se l'edizione non ha finanziamento associato
 */
public record ExportConfig(
        String nomeIstituto,
        Long edizioneId,
        String nomeEdizione,
        int mese,
        int anno,
        Locale locale,
        String intestazione,
        String metadatiIstituto,
        String nomeFinanziamento
) {}
