# Decisões técnicas e trade-offs

| Decisão | Benefício | Trade-off |
| --- | --- | --- |
| Node.js como orquestrador | Agenda, processos, timeout e auditoria em uma camada | Duas runtimes precisam ser operadas |
| Python preservado no processamento | Reaproveita regras e bibliotecas existentes | Contrato entre processos deve ser explícito |
| Execução sequencial | Evita publicar antes da conclusão | Menor paralelismo, adequado ao fluxo |
| Exclusão mútua | Protege arquivo e caixa de ciclos sobrepostos | Um ciclo travado precisa expirar |
| SQLite para auditoria | Simples, local e transacional | Não substitui observabilidade central em escala |
| SMB para entrega | Compatível com o consumo autorizado existente | Depende de rede, permissões e recuperação |
| IA como apoio de classificação | Reduz trabalho repetitivo | Exige governança, revisão e minimização |

## Fronteira de responsabilidade

Python conhece a mensagem, as regras e a geração do arquivo. Node.js conhece o ciclo operacional. Essa separação evita espalhar agendamento e controle de falhas pelos scripts de negócio.

