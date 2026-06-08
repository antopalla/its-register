package it.its_register.backend.model;

/**
 * Tipo di documento di chiusura modulo generato dal docente.
 * Ogni tipo corrisponde a una sottoclasse di AbstractDocumentoGenerator.
 *
 * @see it.its_register.backend.pattern.template.AbstractDocumentoGenerator
 */
public enum TipoDocumento {
    /** Dichiarazione del docente con ore svolte e data firma. */
    DICHIARAZIONE,
    /** Programma didattico effettivamente svolto (lezioni e argomenti). */
    PROGRAMMA_DIDATTICO,
    /** Valutazione d'aula con voti e percentuali presenze per ogni studente. */
    VALUTAZIONE_AULA
}
