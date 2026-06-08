package it.its_register.backend.security;

import io.jsonwebtoken.Claims;
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.security.Keys;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.security.core.userdetails.UserDetails;
import org.springframework.stereotype.Service;

import javax.crypto.SecretKey;
import java.util.Base64;
import java.util.Date;
import java.util.Map;
import java.util.function.Function;

/**
 * Gestisce generazione e validazione dei JWT (Access Token e Refresh Token).
 * <p>
 * Algoritmo: HS256. Il secret è Base64-encoded e iniettato da
 * {@code security.jwt.secret} — mai committato in chiaro in produzione.
 * </p>
 * <p>
 * Access Token TTL: configurabile via {@code app.jwt.access-ttl-minutes} (default 15 min).
 * Refresh Token TTL: configurabile via {@code app.jwt.refresh-ttl-days} (default 7 giorni).
 * Il Refresh Token non porta claim di dominio — serve solo per il rinnovo
 * e viene validato verificando il DB (token persistito per revoca).
 * </p>
 */
@Slf4j
@Service
public class JwtService {

    private final SecretKey secretKey;
    private final long accessExpirationMs;
    private final long refreshExpirationMs;

    public JwtService(
            @Value("${security.jwt.secret}") String secret,
            @Value("${app.jwt.access-ttl-minutes:15}") long accessTtlMinutes,
            @Value("${app.jwt.refresh-ttl-days:7}") long refreshTtlDays) {
        // Il secret arriva come Base64 — lo decodifichiamo per ottenere i byte
        byte[] keyBytes = Base64.getDecoder().decode(secret);
        this.secretKey = Keys.hmacShaKeyFor(keyBytes);
        this.accessExpirationMs = accessTtlMinutes * 60 * 1000L;
        this.refreshExpirationMs = refreshTtlDays * 24 * 60 * 60 * 1000L;
    }

    // ===== Generazione token =====

    /**
     * Genera un Access Token con i claim di dominio (ruolo, uid, mail, mustChangePassword).
     *
     * @param extraClaims claim aggiuntivi da includere nel payload
     * @param utente      l'utente per cui generare il token (username come subject)
     * @return il token JWT compatto firmato
     */
    public String generaAccessToken(Map<String, Object> extraClaims, UserDetails utente) {
        return Jwts.builder()
                .claims(extraClaims)
                .subject(utente.getUsername())
                .issuedAt(new Date())
                .expiration(new Date(System.currentTimeMillis() + accessExpirationMs))
                .signWith(secretKey, Jwts.SIG.HS256)
                .compact();
    }

    /**
     * Genera un Refresh Token minimo — solo subject e scadenza, nessun claim di dominio.
     *
     * @param utente l'utente per cui generare il refresh token
     * @return il refresh token JWT compatto firmato
     */
    public String generaRefreshToken(UserDetails utente) {
        return Jwts.builder()
                .subject(utente.getUsername())
                .issuedAt(new Date())
                .expiration(new Date(System.currentTimeMillis() + refreshExpirationMs))
                .signWith(secretKey, Jwts.SIG.HS256)
                .compact();
    }

    // ===== Estrazione claim =====

    /**
     * Estrae il subject (username) dal token.
     */
    public String estraiUsername(String token) {
        return estraiClaim(token, Claims::getSubject);
    }

    /**
     * Estrae il ruolo dell'utente dal claim {@code ruolo}.
     */
    public String estraiRuolo(String token) {
        return estraiClaim(token, claims -> claims.get("ruolo", String.class));
    }

    /**
     * Estrae l'id del database dell'utente dal claim {@code uid}.
     */
    public Long estraiUserId(String token) {
        return estraiClaim(token, claims -> {
            Object uid = claims.get("uid");
            if (uid instanceof Integer i) return i.longValue();
            if (uid instanceof Long l) return l;
            return null;
        });
    }

    /**
     * Estrae il flag mustChangePassword dal claim omonimo.
     */
    public boolean estraiMustChangePassword(String token) {
        return estraiClaim(token, claims -> {
            Object flag = claims.get("mustChangePassword");
            return Boolean.TRUE.equals(flag);
        });
    }

    /**
     * Estrae l'email dal claim {@code mail}.
     */
    public String estraiEmail(String token) {
        return estraiClaim(token, claims -> claims.get("mail", String.class));
    }

    // ===== Validazione =====

    /**
     * Verifica che il token sia valido (firma corretta, non scaduto, subject coincide).
     *
     * @param token    il JWT da validare
     * @param username lo username atteso come subject
     * @return true se il token è valido
     */
    public boolean isTokenValido(String token, String username) {
        try {
            String subject = estraiUsername(token);
            return subject.equals(username) && !isTokenScaduto(token);
        } catch (Exception e) {
            log.debug("Token non valido: {}", e.getMessage());
            return false;
        }
    }

    /**
     * Controlla se il token è scaduto.
     */
    public boolean isTokenScaduto(String token) {
        return estraiClaim(token, Claims::getExpiration).before(new Date());
    }

    // ===== Metodi helper =====

    private <T> T estraiClaim(String token, Function<Claims, T> claimsResolver) {
        Claims claims = estraiTuttiIClaims(token);
        return claimsResolver.apply(claims);
    }

    private Claims estraiTuttiIClaims(String token) {
        return Jwts.parser()
                .verifyWith(secretKey)
                .build()
                .parseSignedClaims(token)
                .getPayload();
    }
}
