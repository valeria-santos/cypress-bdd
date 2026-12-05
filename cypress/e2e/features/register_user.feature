# 1-Criar meu cenário

Feature: Register User
    Eu como cliente
    Quero me cadastrar na aplicação
    Para fazer um pedido de compra

  Background:
    Given I am on register screen

  Scenario: Campo nome vazio
    When I click on Register
    Then I should see message "O campo nome deve ser prenchido" on register

   Scenario: Campo e-mail vazio
    And I fill name "Valeria Santos"
    When I click on Register
    Then I should see message "O campo e-mail deve ser prenchido corretamente" on register

   Scenario: Campo e-mail inválido
    And I fill name "Valeria Santos"
    And I fill email "invalidEmail"
    When I click on Register
    Then I should see message "O campo e-mail deve ser prenchido corretamente" on register

   Scenario: Campo senha vazio
    And I fill name "Valeria Santos"
    And I fill email "valeriasantos@email.com"
    When I click on Register
    Then I should see message "O campo senha deve ter pelo menos 6 dígitos" on register

   Scenario: Campo senha inválido
    And I fill name "Valeria Santos"
    And I fill email "valeriasantos@email.com"
    And I fill password "123"
    When I click on Register
    Then I should see message "O campo senha deve ter pelo menos 6 dígitos" on register

   Scenario: Cadastro de usuário com sucesso
    And I fill name "Valeria Santos"
    And I fill email "valeriasantos@email.com"
    And I fill password "123456"
    When I click on Register
    Then I see success message on register