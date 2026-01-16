Feature: Buscar usuario por ID

  Background:
    * url 'https://serverest.dev'

  Scenario: Buscar usuario existente
    Given path '/usuarios/0uxuPY0cbmQhpEz1'
    When method GET
    Then status 200
    And match response._id == '0uxuPY0cbmQhpEz1'