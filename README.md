# SAS E-mail

![Capa do case SAS E-mail](assets/capa.svg)

> Estudo de caso de uma automação da AEBEL para leitura, classificação e consolidação de e-mails da Ouvidoria hospitalar. O fluxo visual é conceitual; contas, mensagens, prompts, tokens, categorias, arquivos e destinos reais não são publicados.

## Visão geral

| Item | Descrição |
| --- | --- |
| Área solicitante | Ouvidoria hospitalar |
| Período | Junho a julho de 2026 |
| Papel | Integração entre Python e Node.js e desenvolvimento da automação |
| Usuários | Colaboradores da Ouvidoria |
| Situação | Produção |
| Tecnologias | Node.js, Python, IMAP, serviço de IA via API, XLSX, SQLite, CRON e SMB |

## O problema

E-mails eram lidos e categorizados manualmente. As informações eram transferidas para arquivos e planilhas de gerenciamento, posteriormente disponibilizados a terceiros autorizados. O fluxo dependia de esforço repetitivo e estava sujeito a atrasos e inconsistências.

## A solução

Uma automação programada lê novas mensagens, executa o processamento Python, usa um serviço de IA autorizado para apoiar a classificação, gera o arquivo consolidado e publica o resultado em um destino controlado. O Node.js coordena agenda, concorrência, timeout, auditoria e publicação.

![Pipeline sanitizado](assets/pipeline.svg)

## Minha contribuição

- Desenvolvimento da integração entre os componentes Python e Node.js.
- Orquestração sequencial e tratamento de falhas.
- Agendamento da rotina e prevenção de execuções concorrentes.
- Auditoria local dos ciclos e etapas.
- Publicação controlada do arquivo final em rede.
- Adequação para execução no ambiente de servidor.

A equipe contribuiu com o planejamento da estrutura do arquivo, a disponibilização segura do acesso ao serviço de IA e a definição do repositório de rede. Reconhecimentos informados: **Éder Mariola, João Cairo e Valter B.**

## Resultado observado

- Leitura de e-mails executada por rotina programada.
- Classificação e geração do arquivo realizadas automaticamente.
- Etapas passam a seguir uma ordem controlada.
- Falhas interrompem a publicação do resultado incompleto.
- Ciclos e publicações ficam auditáveis.

Não há métrica formal de tempo economizado ou volume processado disponível para publicação.

## Arquitetura

![Arquitetura conceitual](assets/arquitetura.svg)

## Confiabilidade operacional

![Controles operacionais](assets/controles-operacionais.svg)

## Documentação

- [Estudo de caso completo](case-study.md)
- [Decisões técnicas](docs/decisoes-tecnicas.md)
- [Segurança, IA e privacidade](docs/seguranca-e-privacidade.md)
- [Aprendizados](docs/aprendizados.md)
- [Autoavaliação](docs/avaliacao.md)
- [Exemplos sintéticos](examples/)

## Confidencialidade

O repositório não contém mensagens, anexos, classificações reais, prompts, credenciais, tokens, contas, servidores, compartilhamentos, caminhos ou código corporativo.

---

**Pedro Porto** — Analista de Desenvolvimento I · Automações, integrações e engenharia de dados.

