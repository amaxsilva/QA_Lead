# Regras de Qualidade no Pipeline

## 1. Objetivo
Estabelecer critérios técnicos e automatizados para garantir que apenas incrementos de código que respeitem o contrato da API (`api-contract.yaml`) e as regras de negócio cheguem aos ambientes produtivos. O foco é a detecção precoce de falhas (Shift-Left Testing) e a proteção da estabilidade do sistema.

## 2. Regras (Mensuráveis)

| Critério | Métrica / Alvo | Ação em caso de falha |
| :--- | :--- | :--- |
| **Execução Funcional** | 100% de sucesso na suíte de regressão Karate. | **Block Deploy** (Erro Crítico) |
| **Conformidade de Contrato** | 100% de validação dos esquemas (JSON Schema/YAML). | **Block Deploy** |
| **Performance de Resposta** | 95% das requisições em Staging abaixo de 400ms. | **Warning** (Alerta para Devs) |
| **Vulnerabilidades** | Zero vulnerabilidades Críticas ou Altas. | **Block Merge** |
| **Estabilidade (Flakiness)** | Zero falhas intermitentes em 3 execuções seguidas. | **Quarentena** (Isolamento do teste) |

## 3. Quando Rodar

### **Pull Request (PR Gate)**
* **Gatilho:** Abertura ou atualização de PR para as branches `develop` ou `main`.
* **Testes:** Smoke Tests (Cenários críticos de Login e Cadastro).
* **Bloqueio:** O botão de "Merge" fica desabilitado até que o build do Maven retorne sucesso.

### **Integração Contínua (CI - Staging)**
* **Gatilho:** Após o merge bem-sucedido.
* **Testes:** Suíte completa de Gestão de Alunos + Testes de Mock de erro.
* **Relatórios:** Geração obrigatória do `karate-summary.html` como artefato da Pipeline.

### **Nightly / Agendado**
* **Gatilho:** Diariamente às 03:00 AM.
* **Testes:** Testes de Sanidade em ambiente de pré-produção e limpeza de dados via API.

## 4. Gate de Deploy (Critérios de Aceite)

Para que o deploy seja autorizado para o ambiente de **Produção**, o pipeline deve validar automaticamente:

1.  **Status Green:** Nenhum teste funcional falhou (exceto cenários marcados explicitamente com `@falha_proposital` para fins de relatório de QA).
2.  **Integridade do Contrato:** O Mock Server e a Feature devem estar em sincronia com o `api-contract.yaml` (validação de `code` e `message`).
3.  **Auditória:** O link do relatório HTML do Karate deve estar anexado ao log de execução para revisão do QA Lead.
4.  **Auto-Rollback:** Se os testes pós-deploy (Smoke) falharem em Produção, o pipeline deve realizar o rollback imediato para a última versão estável.