@account-profile @smoke
Feature: Account Profile API - 4038/cm-bs-accprf-v1/business/account-profile/v1/get
  Como cliente del servicio
  Quiero obtener el perfil de cuenta
  Para validar los diferentes tipos de respuesta

  Background:
    Given url baseUrls.cerbbw00 + '/4038/cm-bs-accprf-v1/business/account-profile/v1/get'
    And header Content-Type = 'application/json'
    # Headers especiales del servicio
    And header channel = 'API'
    And header authorization = 'Bearer mock-token-12345'
    And header token = 'uuid-auth-token-987654321'

  @positive @case0
  Scenario: Obtener perfil de cuenta por defecto YAPE_DEFAULT
    And request { "idYapeAccountLegacy": "96580" }
    When method POST
    Then status 200
    And match response[0] == '#regex (YAPE_DEFAULT|YAPE_COMMERCE|YAPE_ASSISTANT)'

  @negative @case3
  Scenario: Obtener perfil con tipo inválido - error 400
    And request { "profileType": "INVALID_TYPE" }
    When method POST
    Then status 400
    And match response.error == 'idYapeAccountLegacy es requerido'

  @headers @case5
  Scenario: Validar headers especiales - Ejemplo de headers dinámicos
    # Puedes sobreescribir los headers del config dinámicamente
    And header authorization = 'Bearer dynamic-token-xyz'
    And header token = 'dynamic-uuid-123'
    And request { "idYapeAccountLegacy": "96580" }
    When method POST
    Then status 200
    And match response[0] == '#regex (YAPE_DEFAULT|YAPE_COMMERCE|YAPE_ASSISTANT)'
