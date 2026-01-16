Feature: Registrar usuario

  Background:
    * url 'https://serverest.dev'

  Scenario: Registrar usuario
    * def create_user_request =
    """
    {
      "nome": "Fulano da Silva",
      "email": "beltrano27@qa.com.br",
      "password": "teste",
      "administrador": "true"
    }
    """

    Given path '/usuarios'
    And request create_user_request
    When method post
    Then status 201

