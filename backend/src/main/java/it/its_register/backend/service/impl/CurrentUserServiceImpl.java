package it.its_register.backend.service.impl;

import it.its_register.backend.exception.AuthenticationException;
import it.its_register.backend.model.Utente;
import it.its_register.backend.repository.UtenteRepository;
import it.its_register.backend.security.JwtUserPrincipal;
import it.its_register.backend.service.definition.CurrentUserService;
import jakarta.persistence.EntityManager;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;

/**
 * Implementazione di {@link CurrentUserService} che isola i service da SecurityContextHolder.
 */
@Service
@RequiredArgsConstructor
public class CurrentUserServiceImpl implements CurrentUserService {

    private final UtenteRepository utenteRepository;
    private final EntityManager entityManager;

    /**
     * {@inheritDoc}
     */
    @Override
    public Utente getCurrentUser() {
        Long id = getCurrentUserId();
        return utenteRepository.findById(id)
                .orElseThrow(() -> new AuthenticationException("Utente autenticato non trovato nel DB"));
    }

    /**
     * {@inheritDoc}
     */
    @Override
    public Long getCurrentUserId() {
        return getPrincipal().id();
    }

    /**
     * {@inheritDoc}
     */
    @Override
    public String getCurrentUserRole() {
        return getPrincipal().ruolo();
    }

    /**
     * {@inheritDoc}
     */
    @Override
    public Utente getCurrentUserReference() {
        return entityManager.getReference(Utente.class, getCurrentUserId());
    }

    private JwtUserPrincipal getPrincipal() {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        if (auth == null || !(auth.getPrincipal() instanceof JwtUserPrincipal principal)) {
            throw new AuthenticationException("Nessun utente autenticato nella request corrente");
        }
        return principal;
    }
}
