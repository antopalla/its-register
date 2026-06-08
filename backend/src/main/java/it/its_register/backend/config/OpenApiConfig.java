package it.its_register.backend.config;

import io.swagger.v3.oas.models.Components;
import io.swagger.v3.oas.models.OpenAPI;
import io.swagger.v3.oas.models.info.Contact;
import io.swagger.v3.oas.models.info.Info;
import io.swagger.v3.oas.models.security.SecurityRequirement;
import io.swagger.v3.oas.models.security.SecurityScheme;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/**
 * Configurazione SpringDoc OpenAPI per la generazione automatica della Swagger UI.
 * <p>
 * Aggiunge lo schema di autenticazione JWT Bearer in modo che la Swagger UI
 * mostri il pulsante "Authorize" e includa l'header Authorization in ogni request.
 * In produzione, la Swagger UI viene disabilitata via {@code SWAGGER_ENABLED=false}.
 * </p>
 */
@Configuration
public class OpenApiConfig {

    private static final String SECURITY_SCHEME_NAME = "BearerAuth";

    /**
     * Configura l'oggetto OpenAPI con titolo, versione, contatto e schema JWT.
     *
     * @return la configurazione OpenAPI
     */
    @Bean
    public OpenAPI openAPI() {
        return new OpenAPI()
                .info(new Info()
                        .title("ITS Register API")
                        .version("1.0.0")
                        .description("REST API per ITS Register")
                        .contact(new Contact()
                                .name("ITS Academy")))
                .addSecurityItem(new SecurityRequirement().addList(SECURITY_SCHEME_NAME))
                .components(new Components()
                        .addSecuritySchemes(SECURITY_SCHEME_NAME,
                                new SecurityScheme()
                                        .name(SECURITY_SCHEME_NAME)
                                        .type(SecurityScheme.Type.HTTP)
                                        .scheme("bearer")
                                        .bearerFormat("JWT")
                                        .description("Inserire il JWT access token ottenuto da POST /api/auth/login")));
    }
}
