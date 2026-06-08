package it.its_register.backend.security.testsupport;

import it.its_register.backend.security.JwtUserPrincipal;
import org.springframework.security.authentication.UsernamePasswordAuthenticationToken;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.context.SecurityContext;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.security.test.context.support.WithSecurityContextFactory;

import java.util.Arrays;
import java.util.List;

/**
 * Factory che costruisce il {@link SecurityContext} per {@link WithMockJwtUser}.
 * <p>
 * Crea un {@link JwtUserPrincipal} con i valori dell'annotation e lo inserisce
 * nel SecurityContext, simulando esattamente ciò che fa {@link it.its_register.backend.security.JwtAuthenticationFilter}
 * su una request reale autenticata.
 * </p>
 */
public class WithMockJwtUserSecurityContextFactory
        implements WithSecurityContextFactory<WithMockJwtUser> {

    @Override
    public SecurityContext createSecurityContext(WithMockJwtUser annotation) {
        SecurityContext context = SecurityContextHolder.createEmptyContext();

        // Il primo ruolo nell'array è quello principale (matching con @PreAuthorize)
        String ruoloPrincipale = annotation.roles().length > 0 ? annotation.roles()[0] : "ADMIN";

        List<SimpleGrantedAuthority> authorities = Arrays.stream(annotation.roles())
                .map(r -> new SimpleGrantedAuthority("ROLE_" + r))
                .toList();

        JwtUserPrincipal principal = new JwtUserPrincipal(
                annotation.id(),
                annotation.username(),
                ruoloPrincipale,
                annotation.email(),
                authorities
        );

        UsernamePasswordAuthenticationToken auth =
                new UsernamePasswordAuthenticationToken(principal, null, authorities);

        context.setAuthentication(auth);
        return context;
    }
}
