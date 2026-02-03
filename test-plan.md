# Test Plan

## 1. Escopo

### 1.1 Incluído
- **Autenticação**: Validação de acesso via JWT, fluxos de login com sucesso e tratativa de erros (400, 401).
- **Gestão de Alunos (CRUD)**: Criação, leitura, atualização e exclusão de registros.
- **Regras de Negócio Críticas**:
  - Unicidade de CPF e RA.
  - Imutabilidade do RA após criação.
  - Validação de formato de e-mail.
- **Interface (UI)**: Validação de feedback visual para campos obrigatórios (bordas e ícones).

### 1.2 Fora de Escopo
- Testes de performance, carga e estresse.
- Recuperação de senha e fluxos de primeiro acesso.
- Testes de acessibilidade (WCAG).
- Integrações com sistemas externos (ex: envio real de e-mails).

## 2. Tipos de Teste

| Tipo de Teste | Objetivo | Ferramenta/Abordagem |
|---------------|----------|-----------------------|
| **Testes de Contrato (API)** | Validação de schemas JSON e conformidade com o OpenAPI. | Karate DSL |
| **Testes Funcionais** | Garantir que as regras de negócio de aluno (CPF único, RA imutável) funcionem. | Karate DSL / Manual |
| **Testes de Regressão** | Automação dos cenários críticos para garantir estabilidade em novos deploys. | Karate DSL |
| **Smoke Test** | Validação rápida do fluxo de login e listagem de alunos. | Karate DSL |

## 3. Ambientes

| Ambiente | Propósito | Observações |
|----------|-----------|-------------|
| **Mock Environment** | Utilizado para desenvolvimento dos testes enquanto a API real não é fornecida. | Simula comportamentos da API via Karate Mocks. |
| **Staging/QA** | Ambiente espelho da produção para execução das suítes de regressão automatizadas. | Deve refletir a configuração de produção. |

## 4. Estratégia de Dados de Teste

### 4.1 Tipos de Dados
- **Massa Dinâmica**: 
  - Uso de bibliotecas (Java Faker) para geração de CPFs, RAs e e-mails aleatórios.
  - Garante a validade dos testes de criação.
- **Massa Estática**:
  - Usuários de teste pré-definidos (ex: `qa.lead`) para cenários de login.
- **Limpeza de Dados**:
  - Implementação de hooks `After` nos testes para deletar alunos criados (via `DELETE /students/{id}`).

## 5. Critérios de Entrada/Saída

### 5.1 Critérios de Entrada
- BDD refatorado aprovado.
- Contrato de API definido (`api-contract.yaml`).
- Ambiente de mock estável.

### 5.2 Critérios de Saída
- 100% dos testes de severidade **"Crítica"** aprovados.
- Todos os bugs reportados devidamente documentados.

## 6. Riscos Técnicos e Mitigações

| Risco | Impacto | Mitigação |
|-------|---------|-----------|
| **Ambiguidade na Data de Nascimento** | O BDD original sugere que o campo é opcional, mas o contrato técnico permite nulo. | Decisão Técnica: O teste aceitará sucesso com campo vazio para manter compatibilidade com o contrato. |
| **Indisponibilidade de API** | O sistema real não existe no início do projeto. | Uso intensivo de **Karate Mocks** para simular o comportamento do backend. |

## 7. Dependências

1. Disponibilidade do arquivo `api-contract.yaml` atualizado para validação de contrato.
2. Acesso à ferramenta de automação (Karate DSL) e infraestrutura de CI/CD.