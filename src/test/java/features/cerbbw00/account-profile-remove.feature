@account-profile-remove @smoke
Feature: Account Profile API - 4038/cm-bs-accprf-v1/business/account-profile/v1/remove
  Como cliente del servicio
  Quiero removeer el perfil de cuenta
  Para validar los diferentes tipos de respuesta

  Background:
    Given url baseUrls.cerbbw00 + '/4038/cm-bs-accprf-v1/business/account-profile/v1/remove'
    And header Content-Type = 'application/json'
    And header channel = 'API'
    And header authorization = 'Bearer mock-token-12345'
    And header token = 'uuid-auth-token-987654321'

  @positive @case0
  Scenario: Removeer perfil de cuenta YAPE_COMMERCE
    And request { "idYapeAccountLegacy": "96580", "profile": "YAPE_COMMERCE" }
    When method POST
    Then status 200

  @negative @case1
  Scenario: Removeer perfil sin idYapeAccountLegacy - error 400
    And request { "profile": "YAPE_COMMERCE" }
    When method POST
    Then status 400

  @negative @case2
  Scenario: Removeer perfil sin profile - error 400
    And request { "idYapeAccountLegacy": "96580" }
    When method POST
    Then status 400