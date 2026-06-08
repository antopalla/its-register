package it.its_register.backend.pattern.command;

import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;

import java.util.concurrent.LinkedBlockingQueue;

/**
 * Coda condivisa tra il thread HTTP (produttore) e i worker del pool (consumatori).
 * <p>
 * Risorsa condivisa del pattern Command: il thread HTTP chiama {@link #put(ExportCommand)}
 * (bloccante se la coda è piena), i worker chiamano {@link #take()} (bloccante se è vuota).
 * La {@link LinkedBlockingQueue} garantisce thread-safety con lock separati
 * per produttore e consumatore — nessun synchronized necessario.
 * </p>
 */
@Slf4j
@Component
public class ExportQueue {

    private static final int CAPACITA_MASSIMA = 50;

    private final LinkedBlockingQueue<ExportCommand> queue =
            new LinkedBlockingQueue<>(CAPACITA_MASSIMA);

    /**
     * Inserisce un comando nella coda. Blocca il thread HTTP se la coda è piena,
     * finché un worker non libera spazio. Questo è il comportamento corretto:
     * meglio rallentare le richieste che perdere comandi silenziosamente.
     *
     * @param command il comando da accodare
     * @throws InterruptedException se il thread viene interrotto durante l'attesa
     */
    public void put(ExportCommand command) throws InterruptedException {
        queue.put(command);
        log.debug("Comando accodato: jobId={}, size coda={}", command.getJobId(), queue.size());
    }

    /**
     * Preleva il prossimo comando dalla coda. Blocca il worker se la coda è vuota,
     * finché un produttore non inserisce un nuovo comando.
     *
     * @return il prossimo comando da elaborare
     * @throws InterruptedException se il thread viene interrotto durante l'attesa
     */
    public ExportCommand take() throws InterruptedException {
        return queue.take();
    }

    /** Dimensione corrente della coda — utile per monitoraggio. */
    public int size() {
        return queue.size();
    }
}
