package it.its_register.backend.security;

import it.its_register.backend.model.DiarioBordo;
import it.its_register.backend.model.Documento;
import it.its_register.backend.model.StatoIscrizione;
import it.its_register.backend.repository.DiarioBordoRepository;
import it.its_register.backend.repository.DocumentoRepository;
import it.its_register.backend.repository.DocenteModuloRepository;
import it.its_register.backend.repository.IscrizioneEdizioneRepository;
import it.its_register.backend.repository.LezioneRepository;
import it.its_register.backend.repository.StageRepository;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

/**
 * Componente Spring esposto come bean con nome {@code sec} per le espressioni SpEL
 * di {@code @PreAuthorize} che richiedono verifica di ownership.
 *
 * <pre>{@code
 * @PreAuthorize("hasRole('TUTOR_AZ') and @sec.isTutorOf(#id)")
 * @PreAuthorize("hasRole('DOCENTE') and @sec.isDocenteOfModulo(#dto)")
 * }</pre>
 *
 * <p>
 * Questi controlli non possono essere espressi solo con i ruoli Spring Security:
 * richiedono di verificare che la risorsa specifica appartenga all'utente corrente.
 * </p>
 */
@Slf4j
@Component("sec")
@RequiredArgsConstructor
public class SecurityExpressionComponent {

    private final DiarioBordoRepository diarioBordoRepository;
    private final StageRepository stageRepository;
    private final DocenteModuloRepository docenteModuloRepository;
    private final LezioneRepository lezioneRepository;
    private final IscrizioneEdizioneRepository iscrizioneEdizioneRepository;
    private final DocumentoRepository documentoRepository;

    /**
     * Verifica che il tutor aziendale corrente sia assegnato allo stage
     * a cui appartiene la voce del diario di bordo con l'id indicato.
     * Usato su: {@code PATCH /api/diario-bordo/{id}/valida}
     *
     * @param diarioBordoId id della voce del diario da validare
     * @return true se l'utente corrente è il tutor aziendale dello stage
     */
    @Transactional(readOnly = true)
    public boolean isTutorOf(Long diarioBordoId) {
        Long utenteCorrenteId = getUtenteCorrenteId();
        if (utenteCorrenteId == null) return false;

        return diarioBordoRepository.findById(diarioBordoId)
                .map(DiarioBordo::getStage)
                .map(stage -> stage.getTutorAziendale() != null
                        && utenteCorrenteId.equals(stage.getTutorAziendale().getId()))
                .orElse(false);
    }

    /**
     * Verifica che il tutor aziendale corrente sia assegnato allo stage indicato.
     * Usato su detail e diario read surfaces del Tutor Aziendale.
     *
     * @param stageId id dello stage
     * @return true se lo stage appartiene al tutor corrente
     */
    @Transactional(readOnly = true)
    public boolean isTutorOfStage(Long stageId) {
        Long utenteCorrenteId = getUtenteCorrenteId();
        if (utenteCorrenteId == null) return false;

        return stageRepository.findByIdAndTutorAziendaleId(stageId, utenteCorrenteId).isPresent();
    }

    /**
     * Verifica che lo studente corrente stia accedendo al proprio stage attivo.
     * Usato sulle superfici stage/diario student-sensitive.
     *
     * @param stageId id dello stage
     * @return true se lo stage attivo appartiene allo studente corrente
     */
    @Transactional(readOnly = true)
    public boolean isCurrentStudentOfActiveStage(Long stageId) {
        Long utenteCorrenteId = getUtenteCorrenteId();
        if (utenteCorrenteId == null) return false;

        return stageRepository.findByIdAndStudenteIdAndStato(
                stageId,
                utenteCorrenteId,
                it.its_register.backend.model.StatoStage.ATTIVO).isPresent();
    }

    /**
     * Verifica che il docente corrente sia assegnato al modulo indicato nel DTO del voto.
     * Usato su: {@code POST /api/voti}
     *
     * @param moduloId id del modulo su cui si sta inserendo il voto
     * @return true se l'utente corrente è docente di quel modulo
     */
    public boolean isDocenteOfModulo(Long moduloId) {
        Long utenteCorrenteId = getUtenteCorrenteId();
        if (utenteCorrenteId == null) return false;

        return docenteModuloRepository.existsByDocenteIdAndModuloId(utenteCorrenteId, moduloId);
    }

    /**
     * Verifica che il docente corrente sia assegnato al modulo nell'edizione indicata.
     * Usato su superfici modulo/edizione-sensitive come valutazioni e documenti di chiusura.
     *
     * @param moduloId id del modulo
     * @param edizioneId id dell'edizione
     * @return true se esiste l'assegnazione docente-modulo-edizione
     */
    public boolean isDocenteOfModuloInEdizione(Long moduloId, Long edizioneId) {
        Long utenteCorrenteId = getUtenteCorrenteId();
        if (utenteCorrenteId == null || edizioneId == null) return false;

        return docenteModuloRepository.existsByDocenteIdAndModuloIdAndEdizioneId(
                utenteCorrenteId, moduloId, edizioneId);
    }

    /**
     * Verifica se il docente corrente può inserire un voto per uno studente sul modulo indicato.
     * La permission richiede un'assegnazione reale su almeno una delle edizioni in cui lo studente
     * è iscritto per quel modulo.
     *
     * @param moduloId id del modulo
     * @param studenteId id dello studente
     * @return true se il voto resta nel perimetro del docente
     */
    @Transactional(readOnly = true)
    public boolean canInsertVoto(Long moduloId, Long studenteId) {
        Long utenteCorrenteId = getUtenteCorrenteId();
        if (utenteCorrenteId == null || moduloId == null || studenteId == null) return false;

        return docenteModuloRepository.findEdizioneIdsByDocenteIdAndModuloId(utenteCorrenteId, moduloId)
                .stream()
                .anyMatch(edizioneId -> iscrizioneEdizioneRepository
                        .existsByStudenteIdAndEdizioneId(studenteId, edizioneId));
    }

    /**
     * Verifica che l'id richiesto coincida con l'utente autenticato corrente.
     * Usato per permettere a uno STUDENTE di accedere solo ai propri dati.
     *
     * @param userId id richiesto dalla route
     * @return true se l'utente corrente coincide con l'id richiesto
     */
    public boolean isCurrentUser(Long userId) {
        Long utenteCorrenteId = getUtenteCorrenteId();
        return utenteCorrenteId != null && userId != null && utenteCorrenteId.equals(userId);
    }

    /**
     * Verifica che il docente corrente sia assegnato al modulo della lezione indicata.
     * Usato su: {@code PATCH /api/lezioni/{id}/argomento}
     *
     * @param lezioneId id della lezione da modificare
     * @return true se l'utente corrente è docente del modulo di quella lezione
     */
    @Transactional(readOnly = true)
    public boolean isDocenteOfLezione(Long lezioneId) {
        Long utenteCorrenteId = getUtenteCorrenteId();
        if (utenteCorrenteId == null) return false;

        return lezioneRepository.findById(lezioneId)
                .map(l -> docenteModuloRepository.existsByDocenteIdAndModuloIdAndEdizioneId(
                        utenteCorrenteId,
                        l.getModulo().getId(),
                        l.getEdizione().getId()))
                .orElse(false);
    }

    /**
     * Verifica l'accesso ai materiali di una lezione per il ruolo corrente.
     * ADMIN e TUTOR possono sempre accedere; DOCENTE solo se proprietario del modulo;
     * STUDENTE solo se iscritto attivamente all'edizione della lezione.
     *
     * @param lezioneId id della lezione
     * @return true se l'utente corrente può vedere i materiali della lezione
     */
    @Transactional(readOnly = true)
    public boolean canAccessMaterialiLezione(Long lezioneId) {
        Long utenteCorrenteId = getUtenteCorrenteId();
        if (utenteCorrenteId == null) return false;

        return switch (getRuoloCorrente()) {
            case "ADMIN", "TUTOR" -> true;
            case "DOCENTE" -> isDocenteOfLezione(lezioneId);
            case "STUDENTE" -> lezioneRepository.findById(lezioneId)
                    .map(lezione -> iscrizioneEdizioneRepository
                            .findByStudenteIdAndStato(utenteCorrenteId, StatoIscrizione.ATTIVA)
                            .map(iscrizione -> lezione.getEdizione() != null
                                    && lezione.getEdizione().getId() != null
                                    && lezione.getEdizione().getId().equals(iscrizione.getEdizione().getId()))
                            .orElse(false))
                    .orElse(false);
            default -> false;
        };
    }

    /**
     * Verifica l'accesso a un documento per ID. Il controllo considera il ruolo corrente
     * e, per DOCENTE/STUDENTE, risale alla lezione o al modulo proprietario.
     *
     * @param documentoId id del documento
     * @return true se il documento è accessibile all'utente corrente
     */
    @Transactional(readOnly = true)
    public boolean canAccessDocumento(Long documentoId) {
        Long utenteCorrenteId = getUtenteCorrenteId();
        if (utenteCorrenteId == null) return false;

        return documentoRepository.findByIdWithAccessContext(documentoId)
                .map(documento -> switch (getRuoloCorrente()) {
                    case "ADMIN", "TUTOR" -> true;
                    case "DOCENTE" -> canDocenteAccessDocumento(utenteCorrenteId, documento);
                    case "STUDENTE" -> documento.getLezione() != null
                            && canAccessMaterialiLezione(documento.getLezione().getId());
                    default -> false;
                })
                .orElse(false);
    }

    private boolean canDocenteAccessDocumento(Long utenteCorrenteId, Documento documento) {
        if (documento.getLezione() != null) {
            return isDocenteOfLezione(documento.getLezione().getId());
        }
        if (documento.getModulo() != null) {
            return docenteModuloRepository.existsByDocenteIdAndModuloId(
                    utenteCorrenteId,
                    documento.getModulo().getId());
        }
        return false;
    }

    private Long getUtenteCorrenteId() {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        if (auth == null || !(auth.getPrincipal() instanceof JwtUserPrincipal principal)) {
            return null;
        }
        return principal.id();
    }

    private String getRuoloCorrente() {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        if (auth == null || !(auth.getPrincipal() instanceof JwtUserPrincipal principal)) {
            return "";
        }
        return principal.ruolo();
    }
}
