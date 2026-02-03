@ignore_mock
Feature: Mock Server - Fidelidade ao Contrato

Background:
  * def responseHeaders = { 'Content-Type': 'application/json' }

# 01 - Login (Erro 400 - Obrigatórios)
Scenario: pathMatches('/auth/login')
  * def response = { code: 'VALIDATION_ERROR', message: 'Você precisa preencher os campos obrigatórios' }
  * def responseStatus = 400

# 02 - Cadastro Sucesso
Scenario: pathMatches('/students') && methodIs('post') && request.name == 'João Silva'
  * def response = request
  * set response.id = 'uuid-123'
  * def responseStatus = 201

# 03 - Cadastro Duplicado (409)
Scenario: pathMatches('/students') && methodIs('post') && request.name == 'Duplicado'
  * def response = { code: 'CONFLICT', message: 'CPF ou RA já cadastrado' }
  * def responseStatus = 409

# 04 - Edição (PUT - Falha Proposital)
Scenario: pathMatches('/students/{id}') && methodIs('put')
  * def response = { code: 'VALIDATION_ERROR', message: 'RA é imutável' }
  * def responseStatus = 400

# 05 - Exclusão
Scenario: pathMatches('/students/uuid-123') && methodIs('delete')
  * def response = ''
  * def responseStatus = 204

# Fallback
Scenario:
  * def response = { code: 'NOT_FOUND', message: 'Caminho não mapeado' }
  * def responseStatus = 404