package it.its_register.backend.service.definition;

import it.its_register.backend.dto.request.*;
import it.its_register.backend.dto.response.CredenzialDownloadResponse;
import it.its_register.backend.dto.response.LoginResponse;

/**
 * Servizio per l'autenticazione e la gestione delle credenziali.
 */
public interface AuthService {

    /**
     * Autentica un utente e restituisce access token, refresh token e flag primo accesso.
     *
     * @param request username e password
     * @return i token JWT e mustChangePassword
     * @throws it.its_register.backend.exception.AuthenticationException se le credenziali sono errate
     */
    LoginResponse login(LoginRequest request);

    /**
     * Rinnova l'access token a partire da un refresh token valido.
     *
     * @param request il refresh token
     * @return il nuovo access token
     * @throws it.its_register.backend.exception.AuthenticationException se il refresh token è scaduto o revocato
     */
    LoginResponse refresh(RefreshTokenRequest request);

    /**
     * Revoca il refresh token dell'utente corrente (logout).
     *
     * @param request il refresh token da revocare
     */
    void logout(RefreshTokenRequest request);

    /**
     * Cambio password obbligatorio al primo accesso.
     * Non richiede la password attuale — il flag passwordDaModificare garantisce
     * che si tratti del primo accesso.
     *
     * @param request la nuova password e la conferma
     * @throws it.its_register.backend.exception.ValidationException se le password non coincidono
     */
    void primoAccesso(PrimoAccessoRequest request);

    /**
     * Cambio password volontario dell'utente autenticato.
     * Richiede la password attuale per verifica.
     *
     * @param request password attuale, nuova e conferma
     * @throws it.its_register.backend.exception.ValidationException se la password attuale è errata
     *                                                                 o le nuove non coincidono
     */
    void cambiaPassword(CambioPasswordRequest request);

    /**
     * Crea una richiesta di reset password e notifica tutti gli admin.
     * La risposta è sempre 200 per non rivelare se lo username esiste.
     *
     * @param request lo username dell'utente che ha dimenticato la password
     */
    void richiediReset(PasswordDimenticataRequest request);

    /**
     * Esegue il reset della password per l'utente indicato dalla richiesta (solo ADMIN).
     * Genera una nuova password temporanea e imposta passwordDaModificare=true.
     *
     * @param resetId l'ID della PasswordResetRequest
     * @return il DTO con l'URL per il download del file credenziali
     * @throws it.its_register.backend.exception.ResourceNotFoundException se la richiesta non esiste
     */
    CredenzialDownloadResponse resetPassword(Long resetId);
}
