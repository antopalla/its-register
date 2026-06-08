package it.its_register.backend.security.testsupport;

import org.springframework.security.test.context.support.WithSecurityContext;

import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;

/**
 * Annotation per simulare un utente autenticato con {@link it.its_register.backend.security.JwtUserPrincipal}
 * nei test di controller e integration test.
 * <p>
 * Da usare al posto di {@code @WithMockUser} quando il codice sotto test
 * fa cast del principal a {@code JwtUserPrincipal} — altrimenti si otterrebbe
 * una {@code ClassCastException}.
 * </p>
 *
 * <pre>{@code
 * @Test
 * @WithMockJwtUser(id = 1L, username = "tutor_test", roles = {"TUTOR"})
 * void testFirmaLezione() throws Exception { ... }
 * }</pre>
 */
@Target({ElementType.METHOD, ElementType.TYPE})
@Retention(RetentionPolicy.RUNTIME)
@WithSecurityContext(factory = WithMockJwtUserSecurityContextFactory.class)
public @interface WithMockJwtUser {

    /** ID database dell'utente simulato. */
    long id() default 1L;

    /** Username dell'utente simulato. */
    String username() default "test_user";

    /** Ruolo senza prefisso ROLE_ (es. "ADMIN", "TUTOR"). */
    String[] roles() default {"ADMIN"};

    /** Email dell'utente simulato. */
    String email() default "test@its-register.it";
}
