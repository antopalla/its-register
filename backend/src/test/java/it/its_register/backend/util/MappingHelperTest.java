package it.its_register.backend.util;

import it.its_register.backend.model.StatoLezioneEnum;
import it.its_register.backend.model.Tutor;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.time.LocalTime;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Test per MappingHelper: statoLezioneToString, calcolaOreAssenza, discriminatoreToRuolo.
 */
class MappingHelperTest {

    private final MappingHelper helper = new MappingHelper();

    @Test
    @DisplayName("statoLezioneToString | stato PIANIFICATA | restituisce 'PIANIFICATA'")
    void testStatoLezioneToString_StatoPianificata_RestituiscePianificata() {
        assertEquals("PIANIFICATA", helper.statoLezioneToString(StatoLezioneEnum.PIANIFICATA));
    }

    @Test
    @DisplayName("statoLezioneToString | stato null | restituisce null")
    void testStatoLezioneToString_StatoNull_RestitoisceNull() {
        assertNull(helper.statoLezioneToString(null));
    }

    @Test
    @DisplayName("calcolaOreAssenza | intervallo di 2 ore | restituisce 2.0")
    void testCalcolaOreAssenza_IntervallodiDueOre_Restituisce2punto0() {
        LocalTime inizio = LocalTime.of(9, 0);
        LocalTime fine   = LocalTime.of(11, 0);

        assertEquals(2.0, helper.calcolaOreAssenza(inizio, fine), 0.001);
    }

    @Test
    @DisplayName("calcolaOreAssenza | orario inizio null | restituisce null")
    void testCalcolaOreAssenza_OrarioInizioNull_RestitoisceNull() {
        assertNull(helper.calcolaOreAssenza(null, LocalTime.of(11, 0)));
    }

    @Test
    @DisplayName("calcolaOreAssenza | orario fine null | restituisce null")
    void testCalcolaOreAssenza_OrarioFineNull_RestitoisceNull() {
        assertNull(helper.calcolaOreAssenza(LocalTime.of(9, 0), null));
    }

    @Test
    @DisplayName("discriminatoreToRuolo | classe Tutor | restituisce 'TUTOR'")
    void testDiscriminatoreToRuolo_ClasseTutor_RestituisceTutor() {
        Class<?> tutor = Tutor.class;

        assertEquals("TUTOR", helper.discriminatoreToRuolo(tutor));
    }

    @Test
    @DisplayName("discriminatoreToRuolo | classe null | restituisce null")
    void testDiscriminatoreToRuolo_ClasseNull_RestitoisceNull() {
        assertNull(helper.discriminatoreToRuolo(null));
    }
}
