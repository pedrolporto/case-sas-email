-- Exemplo local sobre uma auditoria fictícia, sem mensagens ou dados pessoais.
SELECT
    status_ciclo,
    COUNT(*) AS quantidade_ciclos,
    ROUND(AVG(duracao_total_ms)) AS duracao_media_ms
FROM ciclo_auditoria_demonstracao
WHERE inicio_ciclo >= :inicio_periodo
  AND inicio_ciclo < :fim_periodo
GROUP BY status_ciclo;

