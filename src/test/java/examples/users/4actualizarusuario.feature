Feature: Actualizar usuario existente

  Background:
    * url 'https://serverest.dev'

    # Actualizar usuario con PUT
    Scenario: Actualizar usuario por ID
    Given path '/usuarios/' + '0uxuPY0cbmQhpEz1'
    And request
      """
      {
        "nome": "Usuario Actualizado",
        "email": "usuario.actualizado28@qa.com",
        "password": "5678",
        "administrador": "false"
      }
      """
    When method PUT
    Then status 200
    And match response.message == "Registro alterado com sucesso"