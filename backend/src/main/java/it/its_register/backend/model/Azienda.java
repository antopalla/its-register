package it.its_register.backend.model;

import jakarta.persistence.*;
import lombok.*;

/**
 * Azienda ospitante gli stage degli studenti di anno 2.
 * <p>
 * Separata da {@link TutorAziendale} per evitare duplicazioni: un'azienda
 * può avere più tutor aziendali, ma i dati anagrafici (pIva, sede) sono unici.
 * No cascade: se un tutor aziendale viene disattivato, i dati dell'azienda devono
 * rimanere per la storicità degli stage.
 * </p>
 */
@Entity
@Table(name = "azienda")
@Getter
@Setter
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class Azienda {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String ragioneSociale;

    @Column(nullable = false, unique = true)
    private String pIva;

    private String sedeLegale;
    private String referente;
    private String telefono;
    private String email;

    @Override
    public boolean equals(Object o) {
        if (this == o) return true;
        if (!(o instanceof Azienda that)) return false;
        return id != null && id.equals(that.id);
    }

    @Override
    public int hashCode() {
        return getClass().hashCode();
    }
}
