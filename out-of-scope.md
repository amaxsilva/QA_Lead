# Fora de Escopo e Riscos Assumidos

## 1. Funcionalidades Fora de Escopo
Estes itens não serão validados nesta suíte de automação para garantir o foco na lógica de negócio central e na conformidade com o contrato da API.

| Funcionalidade | Justificativa Técnica |
| :--- | :--- |
| **Fidelidade Visual (UI/UX)** | Testar CSS, cores e layout é frágil e não valida a integridade dos dados. O foco está na lógica de resposta do servidor (ex: erro 400). |
| **Fluxos de Recuperação de Acesso** | Itens como "Esqueci minha senha" não estão mapeados no contrato técnico atual (`api-contract.yaml`). |
| **Persistência Física de Dados** | Sem o fornecimento de um sistema real, a validação de escrita em banco de dados é impossível. O Mock garante a validação do contrato de saída. |
| **Validação de Data de Nascimento** | O contrato define como `nullable`, mas o BDD base é omisso. O campo será tratado como opcional para evitar bloqueios por dados inexistentes. |

## 2. Riscos Assumidos e Mitigação
Identificação de pontos sensíveis que podem impactar a qualidade e as estratégias adotadas para proteger o projeto.

| Risco Identificado | Impacto | Estratégia de Mitigação |
| :--- | :--- | :--- |
| **Imutabilidade do RA** | Alto | O cenário 04 valida especificamente que o RA deve ser rejeitado ou ignorado via PUT, garantindo a integridade do registro. |
| **Divergência BDD vs API** | Médio | Priorização da especificação OpenAPI sobre o BDD em caso de conflito, garantindo que a automação siga o contrato técnico oficial. |
| **Fidelidade do Mock Server** | Médio | Uso de Karate Mocks dinâmicos que validam dados específicos (ex: disparar 409 ao identificar nome "Duplicado") para simular comportamento real. |
| **Ausência de Banco Real** | Baixo | Uso de Karate Mocks para validar se o contrato de saída (JSON) está correto após o envio de cada comando. |

## 3. Justificativa de Qualidade
A estratégia adotada prioriza a **Pirâmide de Testes**, focando na camada de serviço e contrato. Isso garante uma execução rápida no pipeline de CI/CD e uma manutenção simplificada, assumindo que a estabilidade do contrato técnico é o requisito primordial para qualquer interface visual ou integração futura.