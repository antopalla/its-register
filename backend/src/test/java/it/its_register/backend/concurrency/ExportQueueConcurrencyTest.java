package it.its_register.backend.concurrency;

import it.its_register.backend.pattern.command.ExportCommand;
import it.its_register.backend.pattern.command.ExportQueue;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.util.List;
import java.util.concurrent.*;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Test di concorrenza per ExportQueue (LinkedBlockingQueue).
 * Verifica thread-safety con N produttori e M consumatori simultanei.
 */
class ExportQueueConcurrencyTest {

    @Test
    @DisplayName("ExportQueue | 5 produttori × 10 comandi + 3 consumatori | nessuna perdita")
    void testExportQueue_NProduttoriMConsumatori_NessunaPerdita() throws InterruptedException {
        // setup
        int nProduttori          = 5;
        int nConsumatori         = 3;
        int comandiPerProduttore = 10;
        int totaleAtteso         = nProduttori * comandiPerProduttore;

        ExportQueue queue = new ExportQueue();
        CountDownLatch startLatch = new CountDownLatch(1);
        CountDownLatch prodLatch  = new CountDownLatch(nProduttori);
        CopyOnWriteArrayList<String> consumati = new CopyOnWriteArrayList<>();
        List<Thread> consumatori = new CopyOnWriteArrayList<>();

        // Produttori
        for (int i = 0; i < nProduttori; i++) {
            final int pid = i;
            new Thread(() -> {
                try {
                    startLatch.await();
                    for (int j = 0; j < comandiPerProduttore; j++) {
                        queue.put(buildMockCommand("p" + pid + "_c" + j));
                    }
                } catch (InterruptedException e) {
                    Thread.currentThread().interrupt();
                } finally {
                    prodLatch.countDown();
                }
            }).start();
        }

        // Consumatori — si fermano quando tutti i produttori hanno finito
        for (int i = 0; i < nConsumatori; i++) {
            Thread t = new Thread(() -> {
                try {
                    startLatch.await();
                    while (!Thread.currentThread().isInterrupted()) {
                        ExportCommand cmd = queue.take();
                        consumati.add(cmd.getJobId());
                    }
                } catch (InterruptedException e) {
                    Thread.currentThread().interrupt();
                }
            });
            consumatori.add(t);
            t.start();
        }

        // call — avvia tutti in contemporanea
        startLatch.countDown();

        // Aspetta che tutti i produttori abbiano finito
        assertTrue(prodLatch.await(10, TimeUnit.SECONDS));

        // Aspetta che la coda si svuoti
        long deadline = System.currentTimeMillis() + 5000;
        while (queue.size() > 0 && System.currentTimeMillis() < deadline) {
            Thread.sleep(50);
        }

        // Ferma i consumatori
        consumatori.forEach(Thread::interrupt);

        // assert — nessuna perdita di comandi
        assertEquals(totaleAtteso, consumati.size(), "Devono essere stati consumati tutti i comandi");
    }

    private ExportCommand buildMockCommand(String jobId) {
        return new ExportCommand() {
            @Override public byte[] execute() { return new byte[0]; }
            @Override public String getJobId() { return jobId; }
        };
    }
}
