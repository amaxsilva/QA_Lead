Feature: Gestão de Alunos - Execução Técnica

Background:
  * def mock = karate.start('MockServer.feature')
  * url 'http://localhost:' + mock.port
  * header Authorization = 'Bearer token-fake-jwt'

  Scenario: 01 - Validar erro de campos obrigatórios no Login
    Given path 'auth/login'
    And request { username: 'qa.lead' }
    When method post
    Then status 400
    And match response.message == 'Você precisa preencher os campos obrigatórios'
    And match response.code == 'VALIDATION_ERROR'

  Scenario: 02 - Cadastrar novo aluno com sucesso
    Given path '/students'
    And request { name: 'João Silva', cpf: '12345678901', ra: 'RA123', email: 'joao@email.com' }
    When method post
    Then status 201
    And match response.name == 'João Silva'

  Scenario: 03 - Impedir cadastro de CPF ou RA duplicado
    Given path '/students'
    And request { name: 'Duplicado', cpf: '12345678901', ra: 'RA123', email: 'dup@email.com' }
    When method post
    Then status 409
    And match response.code == 'CONFLICT'

  @falha_proposital
  Scenario: 04 - Tentar editar o RA (Imutabilidade)
    # Este cenário vai falhar propositalmente para o relatório
    Given path '/students/uuid-123'
    And request { name: 'João Silva', ra: 'NOVO_RA_EDITADO' }
    When method put
    Then status 400
    # Se o mock retornar 200, o teste falha aqui.
    And match response.message == 'RA é imutável'
    And match response.code == 'VALIDATION_ERROR'

  Scenario: 05 - Excluir aluno com sucesso
    Given path '/students/uuid-123'
    When method delete
    Then status 204