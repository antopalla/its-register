package it.its_register.backend.security;

import it.its_register.backend.model.Utente;
import it.its_register.backend.repository.UtenteRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.security.core.userdetails.UserDetailsService;
import org.springframework.security.core.userdetails.UsernameNotFoundException;
import org.springframework.stereotype.Service;

/**
 * Carica l'utente dal DB durante il processo di login.
 * <p>
 * Usato dall'{@code AuthenticationManager} al momento del login per verificare
 * le credenziali. Dopo il login, ogni request usa {@link JwtUserPrincipal}
 * ricostruito dai claim del token senza toccare il DB.
 * </p>
 */
@Service
@RequiredArgsConstructor
public class CustomUserDetailsService implements UserDetailsService {

    private final UtenteRepository utenteRepository;

    @Override
    public UserDetails loadUserByUsername(String username) throws UsernameNotFoundException {
        Utente utente = utenteRepository.findByUsername(username)
                .orElseThrow(() -> new UsernameNotFoundException(
                        "Utente non trovato con username: " + username));

        // Restituisce l'entity Utente direttamente — implements UserDetails
        return utente;
    }
}
