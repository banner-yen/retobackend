Feature: Eliminar usuario existente

  Background:
    * url 'https://serverest.dev'

  Scenario: Registrar y eliminar usuario
    # Registrar un usuario nuevo
    Given path '/usuarios'
    And request
      """
      {
        "nome": "Usuario Para Borrar",
        "email": "usuario.borrar29@qa.com",
        "password": "1234",
        "administrador": "false"
      }
      """
    When method POST
    Then status 201
    * def userId = response._id

    # Eliminar usuario por ID
    Given path '/usuarios/' + userId
    When method DELETE
    Then status 200
    And match response.message == "Registro excluído com sucesso"