@account-profile @smoke
Feature: Account Profile API - /v1/account-profile/get
  Como cliente del servicio
  Quiero obtener el perfil de cuenta
  Para validar los diferentes tipos de respuesta

  Background:
    Given url baseUrl
    And header Content-Type = 'application/json'

  @positive @case0
  Scenario: Obtener perfil de cuenta por defecto YAPE_DEFAULT
    Given path 'v1/account-profile/get'
    And request { "profileType": "DEFAULT" }
    When method POST
    Then status 200
    And match response[0] == 'YAPE_DEFAULT'

  @positive @case1
  Scenario: Obtener perfil de cuenta YAPE_CUSTOMER
    Given path 'v1/account-profile/get'
    And request { "profileType": "CUSTOMER" }
    When method POST
    Then status 200
    And match response[0] == 'YAPE_CUSTOMER'

  @positive @case2
  Scenario:Obtener perfil de cuenta YAPE_ALLOWED
    Given path 'v1/account-profile/get'
    And request { "profileType": "ALLOWED" }
    When method POST
    Then status 200
    And match response[0] == 'YAPE_ALLOWED'

  @negative @case3
  Scenario: Obtener perfil con tipo inválido - error 400
    Given path 'v1/account-profile/get'
    And request { "profileType": "INVALID_TYPE" }
    When method POST
    Then status 400
    And match response.error == 'Tipo de perfil inválido'

  @error @case4
  Scenario: Obtener perfil con error de servidor - error 500
    Given path 'v1/account-profile/get'
    And request { "profileType": "SERVER_ERROR" }
    When method POST
    Then status 500
    And match response.error == 'Error interno del servidor'
