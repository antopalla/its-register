package it.its_register.backend.service.impl;

import it.its_register.backend.dto.request.*;
import it.its_register.backend.dto.response.CredenzialDownloadResponse;
import it.its_register.backend.dto.response.LoginResponse;
import it.its_register.backend.event.PasswordResetRichiestoEvent;
import it.its_register.backend.exception.AuthenticationException;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.exception.ValidationException;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.PasswordResetRequestRepository;
import it.its_register.backend.repository.RefreshTokenRepository;
import it.its_register.backend.repository.UtenteRepository;
import it.its_register.backend.security.JwtService;
import it.its_register.backend.service.definition.AuthService;
import it.its_register.backend.service.definition.CredenzialiService;
import it.its_register.backend.service.definition.CurrentUserService;
import it.its_register.backend.service.definition.PasswordGeneratorService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.context.ApplicationEventPublisher;
import org.springframework.security.authentication.AuthenticationManager;
import org.springframework.security.authentication.BadCredentialsException;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.Map;

/**
 * Implementazione di {@link AuthService} per l'autenticazione e la gestione delle credenziali.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class AuthServiceImpl implements AuthService {

    private final AuthenticationManager    authenticationManager;
    private final UtenteRepository         utenteRepository;
    private final RefreshTokenRepository   refreshTokenRepository;
    private final PasswordResetRequestRepository passwordResetRepository;
    private final JwtService               jwtService;
    private final PasswordEncoder          passwordEncoder;
    private final CurrentUserService       currentUserService;
    private final PasswordGeneratorService passwordGeneratorService;
    private final CredenzialiService       credenzialiService;
    private final ApplicationEventPublisher eventPublisher;

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional
    public LoginResponse login(LoginRequest request) {
        try {
            authenticationManager.authenticate(
                    new UsernamePasswordAuthenticationToken(request.getUsername(), request.getPassword()));
        } catch (BadCredentialsException e) {
            throw new AuthenticationException("Credenziali non valide");
        }

        Utente utente = utenteRepository.findByUsername(request.getUsername())
                .orElseThrow(() -> new AuthenticationException("Utente non trovato"));

        // Revoca i vecchi refresh token prima di emetterne uno nuovo
        refreshTokenRepository.deleteByUtenteId(utente.getId());

        Map<String, Object> claims = Map.of(
                "ruolo",              ruoloDa(utente),
                "uid",                utente.getId(),
                "mail",               utente.getEmail(),
                "mustChangePassword", utente.isPasswordDaModificare()
        );

        String accessToken  = jwtService.generaAccessToken(claims, utente);
        String refreshToken = jwtService.generaRefreshToken(utente);

        // Persiste il refresh token per consentire la revoca al logout
        RefreshToken rt = RefreshToken.builder()
                .token(refreshToken)
                .utente(utente)
                .dataScadenza(LocalDateTime.now().plusDays(7))
                .build();
        refreshTokenRepository.save(rt);

        log.info("Login effettuato per utente={}", utente.getUsername());
        return new LoginResponse(accessToken, refreshToken, utente.isPasswordDaModificare());
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional
    public LoginResponse refresh(RefreshTokenRequest request) {
        RefreshToken rt = refreshTokenRepository.findByToken(request.getRefreshToken())
                .orElseThrow(() -> new AuthenticationException("Refresh token non valido o revocato"));

        if (rt.getDataScadenza().isBefore(LocalDateTime.now())) {
            refreshTokenRepository.delete(rt);
            throw new AuthenticationException("Refresh token scaduto — effettuare il login");
        }

        Utente utente = rt.getUtente();

        Map<String, Object> claims = Map.of(
                "ruolo",              ruoloDa(utente),
                "uid",                utente.getId(),
                "mail",               utente.getEmail(),
                "mustChangePassword", utente.isPasswordDaModificare()
        );

        String nuovoAccessToken = jwtService.generaAccessToken(claims, utente);

        log.info("Access token rinnovato per utente={}", utente.getUsername());
        return new LoginResponse(nuovoAccessToken, request.getRefreshToken(), utente.isPasswordDaModificare());
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional
    public void logout(RefreshTokenRequest request) {
        refreshTokenRepository.findByToken(request.getRefreshToken())
                .ifPresent(rt -> {
                    refreshTokenRepository.delete(rt);
                    log.info("Logout: refresh token revocato per utente={}", rt.getUtente().getUsername());
                });
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional
    public void primoAccesso(PrimoAccessoRequest request) {
        if (!request.getNuovaPassword().equals(request.getConfermaPassword())) {
            throw new ValidationException("confermaPassword", "Le password non coincidono");
        }

        Utente utente = currentUserService.getCurrentUser();
        utente.setPasswordHash(passwordEncoder.encode(request.getNuovaPassword()));
        utente.setPasswordDaModificare(false);
        utenteRepository.save(utente);

        // Revoca tutti i token esistenti — il client dovrà fare login con la nuova password
        refreshTokenRepository.deleteByUtenteId(utente.getId());

        log.info("Primo accesso completato per utente={}", utente.getUsername());
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional
    public void cambiaPassword(CambioPasswordRequest request) {
        if (!request.getNuovaPassword().equals(request.getConfermaPassword())) {
            throw new ValidationException("confermaPassword", "Le password non coincidono");
        }

        Utente utente = currentUserService.getCurrentUser();

        if (!passwordEncoder.matches(request.getPasswordAttuale(), utente.getPasswordHash())) {
            throw new ValidationException("passwordAttuale", "Password attuale non corretta");
        }

        utente.setPasswordHash(passwordEncoder.encode(request.getNuovaPassword()));
        utenteRepository.save(utente);

        log.info("Password cambiata per utente={}", utente.getUsername());
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional
    public void richiediReset(PasswordDimenticataRequest request) {
        // Risposta sempre 200 — non rivela se lo username esiste
        utenteRepository.findByUsername(request.getUsername()).ifPresent(utente -> {
            PasswordResetRequest resetReq = PasswordResetRequest.builder()
                    .utente(utente)
                    .stato(StatoReset.APERTA)
                    .dataRichiesta(LocalDateTime.now())
                    .build();
            passwordResetRepository.save(resetReq);
            eventPublisher.publishEvent(new PasswordResetRichiestoEvent(this, resetReq));
            log.info("Richiesta reset password creata per utente={}", utente.getUsername());
        });
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional
    public CredenzialDownloadResponse resetPassword(Long userId) {
        Utente utente = utenteRepository.findById(userId)
                .orElseThrow(() -> new ResourceNotFoundException("Utente", userId));

        String nuovaPassword = passwordGeneratorService.genera();

        utente.setPasswordHash(passwordEncoder.encode(nuovaPassword));
        utente.setPasswordDaModificare(true);
        utenteRepository.save(utente);

        // Revoca tutti i token esistenti dell'utente
        refreshTokenRepository.deleteByUtenteId(utente.getId());

        log.info("Reset password admin completato per utente={}", utente.getUsername());
        return credenzialiService.generaFileSingolo(utente, nuovaPassword);
    }

    /** Ricava il ruolo dall'annotazione @DiscriminatorValue sulla classe concreta. */
    private String ruoloDa(Utente utente) {
        var dv = utente.getClass().getAnnotation(jakarta.persistence.DiscriminatorValue.class);
        return dv != null ? dv.value() : "ADMIN";
    }
}
