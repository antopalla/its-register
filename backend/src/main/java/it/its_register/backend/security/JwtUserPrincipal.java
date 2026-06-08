package it.its_register.backend.security;

import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;

import java.util.Collection;

/**
 * Principal JWT usato in tutto il sistema dopo l'autenticazione.
 * <p>
 * È un Java record immutabile costruito direttamente dai claim del token,
 * senza alcun accesso al DB. Questo è il principal che si trova nel
 * {@code SecurityContextHolder} per ogni request autenticata.
 * </p>
 * <p>
 * Recuperabile nei service tramite {@code CurrentUserService}, oppure
 * con un cast diretto:
 * <pre>{@code
 * if (auth.getPrincipal() instanceof JwtUserPrincipal p) {
 *     Long id = p.id();
 * }
 * }</pre>
 * </p>
 */
public record JwtUserPrincipal(
        Long id,
        String username,
        String ruolo,
        String email,
        Collection<? extends GrantedAuthority> authorities
) implements UserDetails {

    @Override
    public Collection<? extends GrantedAuthority> getAuthorities() {
        return authorities;
    }

    @Override
    public String getPassword() {
        // Non serve: l'autenticazione avviene tramite JWT, non password
        return null;
    }

    @Override
    public String getUsername() {
        return username;
    }

    @Override
    public boolean isAccountNonExpired() { return true; }

    @Override
    public boolean isAccountNonLocked() { return true; }

    @Override
    public boolean isCredentialsNonExpired() { return true; }

    @Override
    public boolean isEnabled() { return true; }
}
