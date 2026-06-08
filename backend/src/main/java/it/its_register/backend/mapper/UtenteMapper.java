package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.UtenteResponse;
import it.its_register.backend.dto.response.UtenteRidottoResponse;
import it.its_register.backend.model.Utente;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;

import java.util.List;

/**
 * Mapper per la gerarchia {@link Utente} (SINGLE_TABLE).
 * <p>
 * Due viste: completa per ADMIN (tutti i campi), ridotta per gli altri ruoli.
 * Il campo {@code ruolo} viene derivato dall'annotazione {@code @DiscriminatorValue}
 * sulla classe concreta tramite l'expression java().
 * {@code passwordHash} è sempre escluso.
 * </p>
 */
@Mapper(componentModel = "spring")
public interface UtenteMapper {

    /**
     * Vista completa — solo per ADMIN. Espone CF, data nascita, telefono, stato account.
     *
     * @param entity l'utente da mappare
     * @return il DTO completo
     */
    @Mapping(target = "ruolo",
             expression = "java(entity.getClass().getAnnotation(jakarta.persistence.DiscriminatorValue.class) != null " +
                          "? entity.getClass().getAnnotation(jakarta.persistence.DiscriminatorValue.class).value() : \"ADMIN\")")
    @Mapping(target = "specializzazione", ignore = true)
    @Mapping(target = "aziendaId",       ignore = true)
    @Mapping(target = "aziendaNome",     ignore = true)
    @Mapping(target = "downloadUrl",     ignore = true)
    @Mapping(target = "annoCorso",       ignore = true)
    @Mapping(target = "oreAssenza",      ignore = true)
    UtenteResponse toDto(Utente entity);

    /**
     * Vista ridotta — per tutti i ruoli non-ADMIN. Solo nome, cognome, username, ruolo.
     *
     * @param entity l'utente da mappare
     * @return il DTO ridotto
     */
    @Mapping(target = "ruolo",
             expression = "java(entity.getClass().getAnnotation(jakarta.persistence.DiscriminatorValue.class) != null " +
                          "? entity.getClass().getAnnotation(jakarta.persistence.DiscriminatorValue.class).value() : \"ADMIN\")")
    UtenteRidottoResponse toRidottoDto(Utente entity);

    /**
     * Converte una lista di {@link Utente} nella lista di DTO completi.
     *
     * @param entities la lista di utenti da mappare
     * @return la lista di DTO completi
     */
    List<UtenteResponse>        toDtoList(List<Utente> entities);

    /**
     * Converte una lista di {@link Utente} nella lista di DTO ridotti.
     *
     * @param entities la lista di utenti da mappare
     * @return la lista di DTO ridotti (solo nome, cognome, username, ruolo)
     */
    List<UtenteRidottoResponse> toRidottoDtoList(List<Utente> entities);
}
