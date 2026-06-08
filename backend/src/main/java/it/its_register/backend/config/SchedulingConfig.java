package it.its_register.backend.config;

import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.scheduling.TaskScheduler;
import org.springframework.scheduling.annotation.EnableAsync;
import org.springframework.scheduling.annotation.EnableScheduling;
import org.springframework.scheduling.concurrent.ThreadPoolTaskScheduler;

/**
 * Abilita il supporto Spring per scheduling e async, con un {@link TaskScheduler}
 * dedicato per isolare i job periodici dal pool @Async generico.
 * <p>
 * Separare i pool è importante: uno scheduler lento (es. calcolo soglia assenze
 * sull'intero DB) non deve bloccare i job degli altri scheduler.
 * I thread si chiamano "scheduler-" per riconoscerli nei log.
 * </p>
 */
@Configuration
@EnableScheduling
@EnableAsync
public class SchedulingConfig {

    private final int poolSize;

    public SchedulingConfig(
            @Value("${app.scheduler.pool-size:4}") int poolSize) {
        this.poolSize = poolSize;
    }

    /**
     * Pool dedicato agli scheduler @Scheduled.
     * Separato dal pool @Async generico per evitare interferenze.
     * Dimensione configurabile via {@code app.scheduler.pool-size}.
     *
     * @return il task scheduler configurato
     */
    @Bean
    public TaskScheduler taskScheduler() {
        ThreadPoolTaskScheduler scheduler = new ThreadPoolTaskScheduler();
        scheduler.setPoolSize(poolSize);
        scheduler.setThreadNamePrefix("scheduler-");
        scheduler.setWaitForTasksToCompleteOnShutdown(true);
        scheduler.setAwaitTerminationSeconds(30);
        return scheduler;
    }
}
