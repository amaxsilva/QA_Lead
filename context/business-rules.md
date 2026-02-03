# Regras de Negócio (Base) — Gestão de Alunos

Este arquivo descreve regras mínimas para orientar os artefatos do desafio.

## Autenticação
- Campos obrigatórios: `username` e `password`
- Credenciais inválidas retornam **401** com mensagem: "A senha ou o usuário são inválidos"
- Campos ausentes retornam **400** com mensagem: "Você precisa preencher os campos obrigatórios"

## Aluno (Student)
Campos:
- **Nome**: obrigatório (>= 2 caracteres)
- **CPF**: obrigatório (11 dígitos, somente números)
- **RA (Registro Acadêmico)**: obrigatório e **imutável** após criação
- **E-mail**: obrigatório (formato e-mail)
- **Data de nascimento**: *há ambiguidade na base de BDD*:
  - Em um cenário, o cadastro sem data de nascimento ainda tem sucesso.
  - Trate este ponto como risco e documente sua decisão no Test Plan e/ou out-of-scope.md.

Regras adicionais:
- CPF deve ser único por aluno
- RA deve ser único por aluno
- Ao editar um aluno, o RA não pode ser alterado (se enviado, deve ser rejeitado com 400 ou ignorado — decidir e documentar)

## Listagem / Busca
- A home apresenta um campo de busca e lista alunos
- A busca pode filtrar por nome, CPF ou RA (decidir e documentar suposições)

## Exclusão
- Ao excluir, deve haver confirmação (modal). Na API, exclusão retorna **204** quando OK.
