# Estudo de caso — SAS E-mail

## 1. Visão executiva

Automação em produção que coordena a leitura de e-mails da Ouvidoria, classificação apoiada por IA, geração de planilha, auditoria do ciclo e publicação controlada do arquivo final.

| Dimensão | Informação |
| --- | --- |
| Instituição | AEBEL |
| Área solicitante | Ouvidoria hospitalar |
| Período | Junho a julho de 2026 |
| Minha atuação | Integração Python/Node.js e desenvolvimento da orquestração |
| Usuários | Colaboradores da Ouvidoria |
| Situação | Produção |

## 2. Contexto

Mensagens de Ouvidoria precisam ser organizadas com consistência, preservando conteúdo, referência e estado. O produto final é utilizado por pessoas autorizadas para acompanhamento e gestão.

## 3. Situação anterior

Leitura, categorização e transferência para arquivos e planilhas eram realizadas manualmente. O processo consumia tempo, dependia da disponibilidade dos colaboradores e aumentava o risco de diferença entre mensagens recebidas e arquivo consolidado.

## 4. Objetivo

Automatizar o ciclo de leitura, classificação, consolidação e publicação sem perder rastreabilidade e sem disponibilizar um arquivo parcial quando alguma etapa falhar.

## 5. Usuários e stakeholders

| Grupo | Necessidade |
| --- | --- |
| Ouvidoria | Receber arquivo organizado e atualizado |
| Terceiros autorizados | Consultar o resultado no local acordado |
| TI | Operar, diagnosticar e proteger credenciais e dados |
| Serviço de IA autorizado | Processar somente o conteúdo e a finalidade permitidos |

## 6. Meu papel

Desenvolvi a integração entre o processamento Python e o orquestrador Node.js. Estruturei execução sequencial, agenda, timeout, exclusão mútua, auditoria e publicação SMB. A equipe definiu o arquivo, disponibilizou de forma controlada a credencial do serviço de IA e indicou o destino de rede.

## 7. Restrições

- E-mails podem conter dados pessoais ou conteúdo sensível.
- Serviços externos de IA exigem avaliação de finalidade, contrato e minimização.
- Uma falha intermediária não pode resultar em publicação parcial.
- A caixa postal e o compartilhamento exigem credenciais separadas.
- O processo precisa funcionar em ambiente de servidor, sem automação de interface desktop.
- Compatibilidade entre Python, Node.js, rede e formatos precisa ser preservada.

## 8. Descoberta e evolução

1. Mapeamento dos scripts e do arquivo já esperado pela operação.
2. Separação das responsabilidades de processamento e orquestração.
3. Definição da ordem e das condições de sucesso.
4. Criação da agenda e prevenção de sobreposição.
5. Registro de ciclo, etapa e publicação.
6. Adequação do leitor para execução no servidor.
7. Integração do destino SMB e validação do arquivo final.

## 9. Pipeline

![Pipeline conceitual](assets/pipeline.svg)

O Node.js inicia o ciclo, executa o componente Python e aguarda seu resultado. O processamento acessa a caixa postal, normaliza os dados e solicita classificação ao serviço autorizado. Após a geração e validação do arquivo, o orquestrador publica o resultado. Qualquer falha encerra o ciclo antes da publicação.

## 10. Arquitetura

![Arquitetura](assets/arquitetura.svg)

- **Node.js:** agenda, exclusão mútua, timeout, ordem, auditoria e publicação.
- **Python:** leitura IMAP, regras existentes, integração de classificação e geração XLSX.
- **SQLite:** histórico técnico dos ciclos, etapas e publicações.
- **SMB:** destino final controlado do arquivo validado.
- **Variáveis de ambiente:** referências para credenciais e configuração privada.

## 11. Controles de confiabilidade

![Controles operacionais](assets/controles-operacionais.svg)

| Controle | Risco reduzido |
| --- | --- |
| Exclusão mútua | Dois ciclos alterando o mesmo arquivo |
| Timeout | Processo externo bloqueado indefinidamente |
| Ordem sequencial | Publicação antes da geração completa |
| Código de saída | Continuidade após falha silenciosa |
| Arquivo temporário e validação | Resultado incompleto no destino final |
| Auditoria SQLite | Ausência de evidência sobre o ciclo |

## 12. IA aplicada com responsabilidade

O serviço de IA apoia a classificação, mas não elimina a necessidade de governança. A implementação deve limitar o conteúdo enviado, remover elementos desnecessários, proteger o token e prever revisão para casos ambíguos. Prompt, modelo, categorias e contrato reais permanecem privados.

## 13. Segurança e LGPD

- credenciais separadas do código;
- acesso mínimo à caixa postal e ao compartilhamento;
- canal protegido para comunicação externa;
- logs sem corpo de mensagem, token ou anexo;
- retenção controlada de arquivos locais;
- publicação somente após sucesso integral;
- minimização antes do uso de IA;
- trilha técnica para investigação.

## 14. Resultado

A leitura, classificação e geração do arquivo passaram a ocorrer de forma programada e funcional. O ciclo ganhou controle de ordem e evidência técnica, reduzindo a dependência de execução manual.

**Métrica não formalizada:** volume de mensagens, tempo economizado, taxa de classificação e retrabalho precisam de medição interna antes de qualquer divulgação.

## 15. Aprendizado principal

A integração de IA por token com Python mostrou que automação útil depende de muito mais que a chamada ao modelo: execução controlada, privacidade, compatibilidade de ambiente, auditoria e publicação segura determinam a confiabilidade do processo.

## 16. Evoluções possíveis

- formalizar métricas de precisão e revisão humana;
- implementar fila de exceções sem conteúdo sensível em logs;
- reforçar escrita atômica e verificação do arquivo;
- monitorar atraso, duração e falhas dos ciclos;
- automatizar rotação de credenciais;
- documentar retenção e descarte;
- criar testes de integração com caixa e compartilhamento simulados.

## 17. Confidencialidade

Todos os nomes, dados, categorias, arquivos e eventos deste repositório são fictícios. Nenhuma informação permite localizar ou acessar os componentes reais.

