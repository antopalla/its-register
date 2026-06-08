package it.its_register.backend.config;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.scheduling.concurrent.ThreadPoolTaskExecutor;

import java.util.concurrent.Executor;

/**
 * Pool di thread per i metodi annotati con {@code @Async}.
 * <p>
 * Separato dal pool export nativo ({@link it.its_register.backend.pattern.command.ExportWorkerPool})
 * e dal pool scheduler ({@link SchedulingConfig}): ogni dominio ha il suo pool
 * per non creare contesa tra operazioni con latenze diverse.
 * Usato principalmente dal {@code NotificaApplicationEventListener} e da
 * {@code DocumentoServiceImpl} per gli upload asincroni.
 * </p>
 */
@Configuration
public class AsyncConfig {

    private final int corePoolSize;
    private final int maxPoolSize;
    private final int queueCapacity;

    public AsyncConfig(
            @Value("${app.async.core-pool-size:4}") int corePoolSize,
            @Value("${app.async.max-pool-size:8}") int maxPoolSize,
            @Value("${app.async.queue-capacity:100}") int queueCapacity) {
        this.corePoolSize  = corePoolSize;
        this.maxPoolSize   = maxPoolSize;
        this.queueCapacity = queueCapacity;
    }

    /**
     * Executor per le operazioni @Async generiche (eventi, upload documenti).
     * Dimensioni configurabili via {@code app.async.core-pool-size},
     * {@code app.async.max-pool-size} e {@code app.async.queue-capacity}.
     *
     * @return il pool thread configurato
     */
    @Bean(name = "asyncExecutor")
    public Executor asyncExecutor() {
        ThreadPoolTaskExecutor executor = new ThreadPoolTaskExecutor();
        executor.setCorePoolSize(corePoolSize);
        executor.setMaxPoolSize(maxPoolSize);
        executor.setQueueCapacity(queueCapacity);
        executor.setKeepAliveSeconds(60);
        executor.setThreadNamePrefix("async-");
        executor.setWaitForTasksToCompleteOnShutdown(true);
        executor.setAwaitTerminationSeconds(30);
        executor.initialize();
        return executor;
    }
}
