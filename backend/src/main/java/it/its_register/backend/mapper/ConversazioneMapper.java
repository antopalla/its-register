package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.ConversazioneResponse;
import it.its_register.backend.dto.response.UtenteRidottoResponse;
import it.its_register.backend.model.Conversazione;
import it.its_register.backend.model.ConversazionePartecipante;
import it.its_register.backend.model.Utente;
import org.mapstruct.Mapper;
import org.mapstruct.Mapping;
import org.mapstruct.Named;

import java.util.List;

/**
 * Mapper per {@link Conversazione}.
 */
@Mapper(componentModel = "spring", uses = {UtenteMapper.class})
public interface ConversazioneMapper {

    /**
     * Converte un'entity {@link Conversazione} nel DTO di risposta.
     * I partecipanti vengono mappati come lista ridotta via {@code partecipantiToRidotto}.
     *
     * @param entity la conversazione da mappare
     * @return il DTO di risposta
     */
    @Mapping(source = "creatore.id",       target = "creatoId")
    @Mapping(source = "creatore.username", target = "creatoreUsername")
    @Mapping(source = "tipo",              target = "tipo")
    @Mapping(source = "partecipanti",      target = "partecipanti",
             qualifiedByName = "partecipantiToRidotto")
    ConversazioneResponse toDto(Conversazione entity);

    /**
     * Converte una lista di entity {@link Conversazione} in una lista di DTO.
     *
     * @param entities la lista di entity
     * @return la lista di DTO
     */
    List<ConversazioneResponse> toDtoList(List<Conversazione> entities);

    /**
     * Mappa la lista di partecipanti alla conversazione in DTO ridotti,
     * derivando il ruolo dall'annotazione {@code @DiscriminatorValue}.
     *
     * @param partecipanti la lista di {@link ConversazionePartecipante}
     * @return la lista di {@link UtenteRidottoResponse}
     */
    @Named("partecipantiToRidotto")
    default List<UtenteRidottoResponse> partecipantiToRidotto(
            List<ConversazionePartecipante> partecipanti) {
        if (partecipanti == null) return List.of();
        return partecipanti.stream()
                .map(p -> {
                    Utente u = p.getUtente();
                    jakarta.persistence.DiscriminatorValue dv =
                            u.getClass().getAnnotation(jakarta.persistence.DiscriminatorValue.class);
                    String ruolo = dv != null ? dv.value() : "ADMIN";
                    return new UtenteRidottoResponse(
                            u.getId(), u.getUsername(), u.getNome(), u.getCognome(), ruolo);
                })
                .toList();
    }
}
