package it.its_register.backend.model;

import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.security.core.GrantedAuthority;

import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.Collection;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Test unitari sul modello {@link Utente} e sulle sue sottoclassi ({@link Studente},
 * {@link Docente}, {@link Tutor}, {@link TutorAziendale}).
 * <p>
 * Verifica il contratto {@code UserDetails}, la generazione dell'authority Spring Security,
 * il soft-delete tramite {@code attivo}, e i metodi {@code equals}/{@code hashCode}.
 * </p>
 */
class UtenteModelTest {

    // ── Helper ──────────────────────────────────────────────────────────────

    private Utente utenteBase() {
        Utente u = new Utente();
        u.setId(1L);
        u.setEmail("admin@test.it");
        u.setUsername("admin_test");
        u.setPasswordHash("$2a$10$hash");
        u.setNome("Mario");
        u.setCognome("Rossi");
        u.setAttivo(true);
        u.setPasswordDaModificare(true);
        return u;
    }

    // ── getAuthorities ───────────────────────────────────────────────────────

    @Test
    @DisplayName("getAuthorities | utente admin | restituisce ROLE_ADMIN")
    void testGetAuthorities_UtenteAdmin_RestitoisceRoleAdmin() {
        Utente utente = utenteBase();

        Collection<? extends GrantedAuthority> authorities = utente.getAuthorities();

        assertEquals(1, authorities.size());
        assertEquals("ROLE_ADMIN", authorities.iterator().next().getAuthority());
    }

    @Test
    @DisplayName("getAuthorities | Docente | restituisce ROLE_DOCENTE")
    void testGetAuthorities_Docente_RestitoisceRoleDocente() {
        Docente docente = new Docente();
        docente.setId(2L);

        Collection<? extends GrantedAuthority> authorities = docente.getAuthorities();

        assertEquals(1, authorities.size());
        assertEquals("ROLE_DOCENTE", authorities.iterator().next().getAuthority());
    }

    @Test
    @DisplayName("getAuthorities | Studente | restituisce ROLE_STUDENTE")
    void testGetAuthorities_Studente_RestitoisceRoleStudente() {
        Studente studente = new Studente();
        studente.setId(3L);

        Collection<? extends GrantedAuthority> authorities = studente.getAuthorities();

        assertEquals("ROLE_STUDENTE", authorities.iterator().next().getAuthority());
    }

    @Test
    @DisplayName("getAuthorities | Tutor | restituisce ROLE_TUTOR")
    void testGetAuthorities_Tutor_RestitoisceRoleTutor() {
        Tutor tutor = new Tutor();
        tutor.setId(4L);

        Collection<? extends GrantedAuthority> authorities = tutor.getAuthorities();

        assertEquals("ROLE_TUTOR", authorities.iterator().next().getAuthority());
    }

    @Test
    @DisplayName("getAuthorities | TutorAziendale | restituisce ROLE_TUTOR_AZ")
    void testGetAuthorities_TutorAziendale_RestitoisceRoleTutorAz() {
        TutorAziendale ta = new TutorAziendale();
        ta.setId(5L);

        Collection<? extends GrantedAuthority> authorities = ta.getAuthorities();

        assertEquals("ROLE_TUTOR_AZ", authorities.iterator().next().getAuthority());
    }

    // ── UserDetails contract ─────────────────────────────────────────────────

    @Test
    @DisplayName("getPassword | password hash impostato | restituisce il hash")
    void testGetPassword_HashImpostato_RestitoisceHash() {
        Utente u = utenteBase();
        assertEquals("$2a$10$hash", u.getPassword());
    }

    @Test
    @DisplayName("getUsername | username impostato | restituisce username")
    void testGetUsername_UsernameImpostato_RestitoisceUsername() {
        Utente u = utenteBase();
        assertEquals("admin_test", u.getUsername());
    }

    @Test
    @DisplayName("isAccountNonExpired | qualsiasi utente | restituisce true")
    void testIsAccountNonExpired_Qualsiasi_RestitoisceTrue() {
        assertTrue(utenteBase().isAccountNonExpired());
    }

    @Test
    @DisplayName("isAccountNonLocked | qualsiasi utente | restituisce true")
    void testIsAccountNonLocked_Qualsiasi_RestitoisceTrue() {
        assertTrue(utenteBase().isAccountNonLocked());
    }

    @Test
    @DisplayName("isCredentialsNonExpired | qualsiasi utente | restituisce true")
    void testIsCredentialsNonExpired_Qualsiasi_RestitoisceTrue() {
        assertTrue(utenteBase().isCredentialsNonExpired());
    }

    @Test
    @DisplayName("isEnabled | utente attivo | restituisce true")
    void testIsEnabled_UtenteAttivo_RestitoisceTrue() {
        Utente u = utenteBase();
        u.setAttivo(true);
        assertTrue(u.isEnabled());
    }

    @Test
    @DisplayName("isEnabled | utente disattivato | restituisce false")
    void testIsEnabled_UtenteDisattivato_RestitoisceFalse() {
        Utente u = utenteBase();
        u.setAttivo(false);
        assertFalse(u.isEnabled());
    }

    // ── equals e hashCode ────────────────────────────────────────────────────

    @Test
    @DisplayName("equals | stesso id | oggetti considerati uguali")
    void testEquals_StessoId_OggettiUguali() {
        Utente a = utenteBase();
        Utente b = utenteBase();
        assertEquals(a, b);
    }

    @Test
    @DisplayName("equals | id diverso | oggetti diversi")
    void testEquals_IdDiverso_OggettiDiversi() {
        Utente a = utenteBase();
        Utente b = utenteBase();
        b.setId(99L);
        assertNotEquals(a, b);
    }

    @Test
    @DisplayName("equals | id null | oggetti diversi")
    void testEquals_IdNull_OggettiDiversi() {
        Utente a = new Utente();
        Utente b = new Utente();
        // entrambi con id null: non sono lo stesso riferimento
        assertNotEquals(a, b);
    }

    @Test
    @DisplayName("equals | stesso riferimento | uguale a se stesso")
    void testEquals_StessoRiferimento_UgualeASeSstesso() {
        Utente u = utenteBase();
        assertEquals(u, u);
    }

    @Test
    @DisplayName("equals | tipo diverso | non uguale")
    void testEquals_TipoDiverso_NonUguale() {
        Utente u = utenteBase();
        assertNotEquals(u, "stringa");
    }

    @Test
    @DisplayName("hashCode | id presente | coerente con equals")
    void testHashCode_IdPresente_CoherenteConEquals() {
        Utente a = utenteBase();
        Utente b = utenteBase();
        assertEquals(a.hashCode(), b.hashCode());
    }

    @Test
    @DisplayName("hashCode | id null | restituisce 0")
    void testHashCode_IdNull_RestitoisceZero() {
        Utente u = new Utente();
        assertEquals(0, u.hashCode());
    }

    // ── campi anagrafici ─────────────────────────────────────────────────────

    @Test
    @DisplayName("campi anagrafici | tutti impostati | getter restituiscono i valori")
    void testCampiAnagrafici_TuttiImpostati_GetterCorrettti() {
        Utente u = new Utente();
        u.setNome("Luigi");
        u.setCognome("Verdi");
        u.setEmail("luigi@test.it");
        u.setCf("VRDLGU80A01H501X");
        u.setDataNascita(LocalDate.of(1980, 1, 1));
        u.setTelefono("0906000000");
        u.setPasswordDaModificare(false);

        assertEquals("Luigi", u.getNome());
        assertEquals("Verdi", u.getCognome());
        assertEquals("luigi@test.it", u.getEmail());
        assertEquals("VRDLGU80A01H501X", u.getCf());
        assertEquals(LocalDate.of(1980, 1, 1), u.getDataNascita());
        assertEquals("0906000000", u.getTelefono());
        assertFalse(u.isPasswordDaModificare());
    }

    // ── Studente ─────────────────────────────────────────────────────────────

    @Test
    @DisplayName("Studente equals | stesso id | uguali")
    void testStudenteEquals_StessoId_Uguali() {
        Studente a = new Studente();
        a.setId(10L);
        Studente b = new Studente();
        b.setId(10L);
        assertEquals(a, b);
    }

    @Test
    @DisplayName("Studente equals | id null | diversi")
    void testStudenteEquals_IdNull_Diversi() {
        Studente a = new Studente();
        Studente b = new Studente();
        assertNotEquals(a, b);
    }

    @Test
    @DisplayName("Studente hashCode | id null | restituisce 0")
    void testStudenteHashCode_IdNull_RestitoisceZero() {
        Studente s = new Studente();
        assertEquals(0, s.hashCode());
    }

    @Test
    @DisplayName("Studente anno corso | impostato | getter restituisce il valore")
    void testStudenteAnnoCorso_Impostato_GetterCorretto() {
        Studente s = new Studente();
        s.setAnnoCorso(2);
        assertEquals(2, s.getAnnoCorso());
        assertNotNull(s.getIscrizioni());
    }

    // ── Docente ──────────────────────────────────────────────────────────────

    @Test
    @DisplayName("Docente specializzazione | impostata | getter restituisce il valore")
    void testDocenteSpecializzazione_Impostata_GetterCorretto() {
        Docente d = new Docente();
        d.setSpecializzazione("Informatica");
        assertEquals("Informatica", d.getSpecializzazione());
    }

    @Test
    @DisplayName("Docente equals | id diverso | non uguali")
    void testDocenteEquals_IdDiverso_NonUguali() {
        Docente a = new Docente();
        a.setId(1L);
        Docente b = new Docente();
        b.setId(2L);
        assertNotEquals(a, b);
    }

    // ── TutorAziendale ───────────────────────────────────────────────────────

    @Test
    @DisplayName("TutorAziendale azienda | impostata | getter restituisce il valore")
    void testTutorAziendaleAzienda_Impostata_GetterCorretto() {
        Azienda az = new Azienda();
        az.setId(5L);
        az.setRagioneSociale("Acme Srl");

        TutorAziendale ta = new TutorAziendale();
        ta.setAzienda(az);

        assertEquals("Acme Srl", ta.getAzienda().getRagioneSociale());
    }

    @Test
    @DisplayName("TutorAziendale equals | id diverso | non uguali")
    void testTutorAziendaleEquals_IdDiverso_NonUguali() {
        TutorAziendale a = new TutorAziendale();
        a.setId(1L);
        TutorAziendale b = new TutorAziendale();
        b.setId(2L);
        assertNotEquals(a, b);
    }

    @Test
    @DisplayName("TutorAziendale equals | id null | non uguali")
    void testTutorAziendaleEquals_IdNull_NonUguali() {
        TutorAziendale a = new TutorAziendale();
        TutorAziendale b = new TutorAziendale();
        assertNotEquals(a, b);
    }

    // ── Tutor ────────────────────────────────────────────────────────────────

    @Test
    @DisplayName("Tutor equals | stesso id | uguali")
    void testTutorEquals_StessoId_Uguali() {
        Tutor a = new Tutor();
        a.setId(7L);
        Tutor b = new Tutor();
        b.setId(7L);
        assertEquals(a, b);
    }

    @Test
    @DisplayName("Tutor equals | id null | non uguali")
    void testTutorEquals_IdNull_NonUguali() {
        Tutor a = new Tutor();
        Tutor b = new Tutor();
        assertNotEquals(a, b);
    }

    // ── dataCreazione (OnCreate logica) ──────────────────────────────────────

    @Test
    @DisplayName("dataCreazione | impostata manualmente | getter restituisce il valore")
    void testDataCreazione_ImpostataManualmente_GetterCorretto() {
        Utente u = utenteBase();
        LocalDateTime ora = LocalDateTime.now();
        u.setDataCreazione(ora);
        assertEquals(ora, u.getDataCreazione());
    }
}
