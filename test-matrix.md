# Matriz de Testes

| Funcionalidade | Tipo | Prioridade | Automatizado | Ambiente | Criticidade | Observações |
|----------------|------|------------|--------------|----------|-------------|-------------|
| **Autenticação** | API / Funcional | P1 | Sim | Mock / QA | Crítica | Valida o login e a geração de token JWT. |
| **Cadastro de Aluno** | API / Funcional | P1 | Sim | Mock / QA | Crítica | Fluxo principal de negócio (Happy Path). |
| **Validação de CPF/RA** | Regra de Negócio | P1 | Sim | Mock / QA | Alta | Garante que não existam registros duplicados no sistema. |
| **Imutabilidade do RA** | Segurança / API | P1 | Sim | Mock / QA | Crítica | Valida que o RA não pode ser alterado via PUT. |
| **Exclusão de Aluno** | API / Funcional | P2 | Sim | Mock / QA | Média | Retorno HTTP 204 após confirmação na modal. |
| **Feedback de Erro (UI)** | Interface / Visual | P3 | Não | QA | Baixa | Validação de bordas vermelhas e ícones (Teste Manual). |
| **Busca de Alunos** | Funcional | P2 | Não | QA | Média | Validação manual dos filtros de busca por Nome/CPF/RA na home. |

---

## Análise dos Dados:

**Prioridade P1 (Alta):**
- 4 testes automatizados (Autenticação, Cadastro, Validação CPF/RA, Imutabilidade RA)
- Todos críticos ou de alta criticidade
- Foco em API e regras de negócio essenciais

**Prioridade P2 (Média):**
- 1 teste automatizado (Exclusão)
- 1 teste manual (Busca)
- Ambiente QA para ambos

**Prioridade P3 (Baixa):**
- 1 teste manual (Feedback de Erro UI)
- Baixa criticidade
- Interface visual

**Cobertura de Automação:**
- ✅ 5 testes automatizados (71%)
- ❌ 2 testes manuais (29%)
- Foco principal: API e regras de negócio críticas