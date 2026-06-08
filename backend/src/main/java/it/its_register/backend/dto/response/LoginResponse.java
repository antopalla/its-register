package it.its_register.backend.dto.response;

/**
 * Risposta al login — access token, refresh token e flag primo accesso.
 * Java record: immutabile, nessuna logica, costruttore canonico sufficiente.
 */
public record LoginResponse(
        String accessToken,
        String refreshToken,
        boolean mustChangePassword
) {}
