Feature: Listar usuarios

  Background:
    * url 'https://serverest.dev'

  Scenario: Listar todos los usuarios
    Given path '/usuarios'
    When method get
    Then status 200
