Feature: Gestão de Alunos - Casos BDD (Base)

  # Observação:
  # - Este arquivo representa a base existente de BDD do sistema.
  # - Ele contém redundâncias e possíveis inconsistências propositais.
  # - O candidato deverá selecionar 5 cenários e refatorá-los no entregável bdd-refactor.feature.

  Rule: Autenticação
    Scenario: Login com dados válidos
      Given que o usuário esteja na tela de login do app
      And informe dados válidos nos campos "Usuário" e "Senha"
      When ele clicar no botão "Entrar"
      Then ele deverá ser direcionado para a home do app

    Scenario: Preencher apenas campo "Usuário"
      Given que o usuário esteja na tela de login do app
      And informe dados válidos no campo "Usuário"
      When ele clicar no botão "Entrar"
      Then ele deverá receber uma mensagem de erro informando que todos os campos obrigatórios devem ser preenchidos

    Scenario: Preencher apenas campo "Senha"
      Given que o usuário esteja na tela de login do app
      And informe dados válidos no campo "Senha"
      When ele clicar no botão "Entrar"
      Then ele deverá receber uma mensagem de erro informando que todos os campos obrigatórios devem ser preenchidos

    Scenario: Preencher "Usuário" com dado inválido
      Given que o usuário esteja na tela de login do app
      And informe dados inválidos no campo "Usuário"
      And informe dados válidos no campo "Senha"
      When ele clicar no botão "Entrar"
      Then ele deverá receber uma mensagem informando que a senha ou o usuário são inválidos

    Scenario: Preencher "Senha" com dado inválido
      Given que o usuário esteja na tela de login do app
      And informe dados válidos no campo "Usuário"
      And informe dados inválidos no campo "Senha"
      When ele clicar no botão "Entrar"
      Then ele deverá receber uma mensagem informando que a senha ou o usuário são inválidos


  Rule: Cadastro de Aluno
    Scenario: Cadastro com sucesso
      Given que o usuário acesse o app com credenciais válidas
      And clique no botão "Adicionar aluno"
      And preencha os campos "Nome do aluno", "Data de nascimento", "CPF", "Registro acadêmico" e "Email"
      When ele clicar no botão "Adicionar"
      Then o cadastro do aluno deverá ser salvo
      And deverá ser apresentada na tela a mensagem de sucesso "O aluno foi adicionado com sucesso!"

    Scenario: Tentativa de cadastro sem preencher o campo "Nome do aluno"
      Given que o usuário acesse o app com credenciais válidas
      And clique no botão "Adicionar aluno"
      And preencha os campos "Data de nascimento", "CPF", "Registro acadêmico" e "Email"
      When ele clicar no botão "Adicionar"
      Then o campo "Nome do aluno" deverá receber uma borda em vermelho e um ícone de atenção
      And deverá ser apresentada a mensagem de erro "Você precisa preencher os campos obrigatórios"

    Scenario: Tentativa de cadastro sem preencher o campo CPF
      Given que o usuário acesse o app com credenciais válidas
      And clique no botão "Adicionar aluno"
      And preencha os campos "Nome do aluno", "Data de nascimento", "Registro acadêmico" e "Email"
      When ele clicar no botão "Adicionar"
      Then o campo "CPF" deverá receber uma borda em vermelho e um ícone de atenção
      And deverá ser apresentada a mensagem de erro "Você precisa preencher os campos obrigatórios"

    # Nota: este cenário contém uma possível inconsistência proposital com relação a obrigatoriedade.
    Scenario: Tentativa de cadastro sem preencher o campo Data de nascimento
      Given que o usuário acesse o app com credenciais válidas
      And clique no botão "Adicionar aluno"
      And preencha os campos "Nome do aluno", "CPF", "Registro acadêmico" e "E-mail"
      When ele clicar no botão "Adicionar"
      Then os dados deverão ser salvos
      And o usuário deverá receber a mensagem de sucesso "O aluno foi adicionado com sucesso"

    Scenario: Tentativa de cadastro sem preencher o campo Registro acadêmico
      Given que o usuário acesse o app com credenciais válidas
      And clique no botão "Adicionar aluno"
      And preencha os campos "Nome do aluno", "Data de nascimento", "CPF" e "E-mail"
      When ele clicar no botão "Adicionar"
      Then o campo "Registro acadêmico" deverá receber uma borda em vermelho e um ícone de atenção
      And deverá ser apresentada a mensagem de erro "Você precisa preencher os campos obrigatórios"

    Scenario: Tentativa de cadastro sem preencher o campo E-mail
      Given que o usuário acesse o app com credenciais válidas
      And clique no botão "Adicionar aluno"
      And preencha os campos "Nome do aluno", "Data de nascimento", "CPF" e "Registro acadêmico"
      When ele clicar no botão "Adicionar"
      Then o campo "E-mail" deverá receber uma borda em vermelho e um ícone de atenção
      And deverá ser apresentada a mensagem de erro "Você precisa preencher os campos obrigatórios"


  Rule: Listagem
    Scenario: Listagem de alunos
      Given que o usuário acesse o app com credenciais válidas
      When ele acessar a home
      Then ele deverá visualizar um campo de busca e a listagem de alunos já cadastrados na aplicação
      And em cada card correspondente a um aluno deverá visualizar o nome do aluno, o RA, o CPF e os botões de editar e excluir
      And no centro inferior da tela deverá estar disponível o botão "Adicionar aluno"


  Rule: Edição
    Scenario: Clique no botão "Editar"
      Given que o usuário acesse o app com credenciais válidas
      When ele clicar no botão "Editar" referente ao cadastro de um aluno
      Then deverá ser aberta a tela de edição de cadastro de aluno
      And os dados previamente cadastrados deverão ser exibidos em campos editáveis
      And o campo "Registro acadêmico" não deverá ser editável

    Scenario: Edição com sucesso
      Given que o usuário esteja na tela de edição de um cadastro de aluno
      When ele alterar os dados de algum dos campos disponíveis para edição
      And clicar em "Salvar edições"
      Then deverá ser exibida uma mensagem de sucesso informando o usuário que a ação foi bem sucedida

    Scenario: Sair da tela sem clicar em "Salvar alterações"
      Given que o usuário esteja na tela de edição de um cadastro de aluno
      When ele alterar os dados de algum dos campos disponíveis para edição
      And sair da tela sem clicar em "Salvar alterações"
      Then os dados editados não deverão ser salvos

    Scenario: Tentar salvar com um campo obrigatório em branco
      Given que o usuário esteja na tela de edição de um cadastro de aluno
      When ele apagar os dados de algum dos campos obrigatórios
      And clicar em "Salvar edições"
      Then o campo em questão deverá receber uma borda em vermelho e um ícone de atenção
      And deverá ser apresentada a mensagem de erro "Você precisa preencher os campos obrigatórios"
      And as alterações não deverão ser salvas


  Rule: Exclusão
    Scenario: Clique no botão "Excluir"
      Given que o usuário acesse o app com credenciais válidas
      When ele clicar no botão "Excluir" referente ao cadastro de um aluno
      Then deverá ser aberta uma modal de confirmação com dois botões: "Excluir aluno" e "Cancelar"

    Scenario: Clique no botão "Excluir aluno"
      Given que o usuário esteja na modal de exclusão de aluno
      When ele clicar no botão "Excluir aluno"
      Then o registro do aluno deverá ser excluído
      And o usuário deverá receber uma mensagem de sucesso da ação

    Scenario: Clique no botão "Cancelar"
      Given que o usuário esteja no modal de exclusão de aluno
      When ele clicar no botão "Cancelar"
      Then a modal deverá ser fechada
      And o registro do aluno não deverá ser excluído
