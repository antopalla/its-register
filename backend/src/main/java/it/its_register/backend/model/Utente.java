package it.its_register.backend.model;

import jakarta.persistence.*;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import org.springframework.security.core.GrantedAuthority;
import org.springframework.security.core.authority.SimpleGrantedAuthority;
import org.springframework.security.core.userdetails.UserDetails;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.Collection;
import java.util.List;

/**
 * Entità base della gerarchia utenti di ITS Register.
 * <p>
 * Usa la strategia JPA {@code SINGLE_TABLE}: tutti i ruoli condividono
 * la stessa tabella {@code utente}, con il campo {@code ruolo} come discriminatore.
 * Questo ottimizza le query di autenticazione (nessun JOIN) e semplifica
 * la gestione dei permessi.
 * </p>
 * <p>
 * Implementa {@link UserDetails} per l'integrazione diretta con Spring Security —
 * il discriminatore {@code ruolo} diventa l'authority {@code ROLE_<valore>}.
 * </p>
 * <p>
 * ADMIN non ha una sottoclasse dedicata: è semplicemente un {@code Utente}
 * con discriminatore {@code "ADMIN"} e nessun attributo aggiuntivo.
 * </p>
 * <p>
 * Soft-delete tramite {@code attivo = false} — gli utenti non vengono mai
 * eliminati fisicamente per preservare la storicità delle assenze
 * (rendicontazione regionale siciliafse1420).
 * </p>
 */
@Entity
@Table(name = "utente")
@Inheritance(strategy = InheritanceType.SINGLE_TABLE)
@DiscriminatorColumn(name = "ruolo", discriminatorType = DiscriminatorType.STRING)
@DiscriminatorValue("ADMIN")
@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
public class Utente implements UserDetails {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false, unique = true)
    private String email;

    @Column(nullable = false, unique = true)
    private String username;

    @Column(nullable = false)
    private String passwordHash;

    @Column(nullable = false)
    private String nome;

    @Column(nullable = false)
    private String cognome;

    /** Codice fiscale (16 caratteri alfanumerici). Obbligatorio per tutti i ruoli. */
    @Column(length = 16)
    private String cf;

    /** Data di nascita. Obbligatoria per tutti i ruoli. */
    private LocalDate dataNascita;

    /** Numero di telefono opzionale. */
    private String telefono;

    /** false = utente disattivato (soft-delete). Mai eliminare fisicamente. */
    @Column(nullable = false)
    private boolean attivo = true;

    /** true al momento della creazione — azzerato solo dopo il primo cambio password. */
    @Column(nullable = false)
    private boolean passwordDaModificare = true;

    @Column(nullable = false, updatable = false)
    private LocalDateTime dataCreazione;

    @PrePersist
    protected void onCreate() {
        dataCreazione = LocalDateTime.now();
    }

    @Override
    public Collection<? extends GrantedAuthority> getAuthorities() {
        DiscriminatorValue dv = this.getClass().getAnnotation(DiscriminatorValue.class);
        String ruolo = dv != null ? dv.value() : "ADMIN";
        return List.of(new SimpleGrantedAuthority("ROLE_" + ruolo));
    }

    @Override
    public String getPassword() {
        return passwordHash;
    }

    @Override
    public String getUsername() {
        return username;
    }

    @Override
    public boolean isAccountNonExpired() {
        return true;
    }

    @Override
    public boolean isAccountNonLocked() {
        return true;
    }

    @Override
    public boolean isCredentialsNonExpired() {
        return true;
    }

    @Override
    public boolean isEnabled() {
        return attivo;
    }

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof Utente that)) return false;
        return id != null && id.equals(that.id);
    }

    @Override
    public int hashCode() {
        return id == null ? 0 : id.hashCode();
    }
}
