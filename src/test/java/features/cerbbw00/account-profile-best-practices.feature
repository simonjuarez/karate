@account-profile @smoke @regression @api-v1 @auth-required @positive
Feature: Account Profile API - Obtener perfil de cuenta
  """
  Documentación del API:
  ======================
  - Endpoint: /4038/cm-bs-accprf-v1/business/account-profile/v1/get
  - Método: POST
  - Autenticación: Bearer Token + UUID Token
  - Content-Type: application/json

  Descripción:
  -------------
  Este API permite obtener el perfil de cuenta del usuario,
  retornando el tipo de perfil asociado (YAPE_DEFAULT, YAPE_COMMERCE, etc.)

  Códigos de respuesta:
  ----------------------
  - 200: OK - Perfil obtenido exitosamente
  - 400: Bad Request - Parámetros inválidos o faltantes
  - 401: Unauthorized - Token de autenticación inválido
  - 403: Forbidden - Acceso denegado
  - 500: Internal Server Error - Error del servidor

  Tipos de perfil disponibles:
  -----------------------------
  - YAPE_DEFAULT: Perfil por defecto
  - YAPE_COMMERCE: Perfil comercial
  - YAPE_ASSISTANT: Perfil asistente

  Tags de prueba:
  ---------------
  - @smoke: Tests de verificación rápida
  - @regression: Suite completa de regresión
  - @positive: Casos exitosos
  - @negative: Casos de error
  """

  Background: Configuración base para todos los escenarios
    """
    Configuramos la URL base y headers comúnes para evitar duplicación
    """
    Given url baseUrls.cerbbw00
    And path '/4038/cm-bs-accprf-v1/business/account-profile/v1/get'
    And header Content-Type = 'application/json'
    And header channel = 'API'

  # ============================================================================
  # ESCENARIOS POSITIVOS - Casos de éxito
  # ============================================================================

  @positive @case-001 @smoke
  Scenario: Obtener perfil de cuenta por defecto YAPE_DEFAULT
    """
    Verifica que al enviar un idYapeAccountLegacy válido se obtenga
    el perfil por defecto exitosamente.

    Precondiciones:
    - Token de autenticación válido
    - idYapeAccountLegacy existente en BD

    Datos de prueba:
    - idYapeAccountLegacy: 96580
    """
    * def authToken = 'Bearer mock-token-12345'
    * def uuidToken = 'uuid-auth-token-987654321'
    * def requestPayload =
      """
      {
        "idYapeAccountLegacy": "96580"
      }
      """
    And header authorization = authToken
    And header token = uuidToken
    And request requestPayload
    When method POST
    Then status 200
    And match response[0] == '#regex (YAPE_DEFAULT|YAPE_COMMERCE|YAPE_ASSISTANT)'
    And match response[0] == 'YAPE_DEFAULT'
    * def profileType = response[0]
    * print 'Perfil obtenido:', profileType

  @positive @case-002
  Scenario: Obtener perfil de cuenta YAPE_COMMERCE
    """
    Verifica que se obtenga el perfil comercial para cuentas de negocio.
    """
    * def requestPayload = { "idYapeAccountLegacy": "96581" }
    And header authorization = 'Bearer mock-token-12345'
    And header token = 'uuid-auth-token-987654321'
    And request requestPayload
    When method POST
    Then status 200
    And match response[0] == 'YAPE_COMMERCE'

  @positive @case-003
  Scenario: Obtener perfil de cuenta YAPE_ASSISTANT
    """
    Verifica que se obtenga el perfil asistente.
    """
    * def requestPayload = { "idYapeAccountLegacy": "96582" }
    And header authorization = 'Bearer mock-token-12345'
    And header token = 'uuid-auth-token-987654321'
    And request requestPayload
    When method POST
    Then status 200
    And match response[0] == 'YAPE_ASSISTANT'

  @positive @case-004 @headers-dynamic
  Scenario: Validar headers dinámicos - Sobrescribir token de autenticación
    """
    Este escenario demuestra cómo sobreescribir headers del Background
    dinámicamente en cada escenario específico.
    """
    * def dynamicToken = 'Bearer dynamic-token-xyz'
    * def dynamicUuid = 'dynamic-uuid-123'
    * def requestPayload = { "idYapeAccountLegacy": "96580" }
    And header authorization = dynamicToken
    And header token = dynamicUuid
    And request requestPayload
    When method POST
    Then status 200
    And match response[0] == '#regex (YAPE_DEFAULT|YAPE_COMMERCE|YAPE_ASSISTANT)'

  # ============================================================================
  # ESCENARIOS NEGATIVOS - Casos de error
  # ============================================================================

  @negative @case-010 @smoke
  Scenario: Obtener perfil con tipo inválido - error 400
    """
    Verifica que al enviar un tipo de perfil inválido se retorne 400.
    """
    * def requestPayload = { "profileType": "INVALID_TYPE" }
    And header authorization = 'Bearer mock-token-12345'
    And header token = 'uuid-auth-token-987654321'
    And request requestPayload
    When method POST
    Then status 400
    And match response.error == 'idYapeAccountLegacy es requerido'

  @negative @case-011
  Scenario: Obtener perfil sin parámetros requeridos - error 400
    """
    Verifica que al enviar cuerpo vacío se retorne error 400.
    """
    * def requestPayload = {}
    And header authorization = 'Bearer mock-token-12345'
    And header token = 'uuid-auth-token-987654321'
    And request requestPayload
    When method POST
    Then status 400
    And match response.error == '#string'

  @negative @case-012
  Scenario: Obtener perfil con idYapeAccountLegacy vacío - error 400
    """
    Verifica que al enviar un idYapeAccountLegacy vacío se retorne error.
    """
    * def requestPayload = { "idYapeAccountLegacy": "" }
    And header authorization = 'Bearer mock-token-12345'
    And header token = 'uuid-auth-token-987654321'
    And request requestPayload
    When method POST
    Then status 400
    And match response.error == '#string'

  # ============================================================================
  # ESCENARIOS DE AUTENTICACIÓN - Tests de seguridad
  # ============================================================================

  @security @case-020
  Scenario: Obtener perfil sin token de autorización - error 401
    """
    Verifica que sin token de autorización se retorne 401.
    """
    * def requestPayload = { "idYapeAccountLegacy": "96580" }
    And header token = 'uuid-auth-token-987654321'
    And request requestPayload
    When method POST
    Then status 401

  @security @case-021
  Scenario: Obtener perfil con token de autorización inválido - error 401
    """
    Verifica que con token inválido se retorne 401.
    """
    * def requestPayload = { "idYapeAccountLegacy": "96580" }
    And header authorization = 'Bearer invalid-token-xyz'
    And header token = 'uuid-auth-token-987654321'
    And request requestPayload
    When method POST
    Then status 401

  @security @case-022
  Scenario: Obtener perfil sin uuid token - error 401
    """
    Verifica que sin uuid token se retorne 401.
    """
    * def requestPayload = { "idYapeAccountLegacy": "96580" }
    And header authorization = 'Bearer mock-token-12345'
    And request requestPayload
    When method POST
    Then status 401

  # ============================================================================
  # ESCENARIOS PARAMETERIZADOS - Scenario Outline
  # ============================================================================

  @parametrized @positive @case-030
  Scenario Outline: Obtener perfil de cuenta para diferentes IDs
    """
    Ejemplo de Scenario Outline para probar múltiples IDs con un solo bloque.
    Esto reduce duplicación de código y facilita mantenimiento.
    """
    * def requestPayload = { "idYapeAccountLegacy": "<idAccount>" }
    And header authorization = 'Bearer mock-token-12345'
    And header token = 'uuid-auth-token-987654321'
    And request requestPayload
    When method POST
    Then status 200
    And match response[0] == '<expectedProfile>'

    Examples:
      | idAccount | expectedProfile |
      | 96580     | YAPE_DEFAULT    |
      | 96581     | YAPE_COMMERCE   |
      | 96582     | YAPE_ASSISTANT   |

  @parametrized @negative @case-040
  Scenario Outline: Validar errores con diferentes tipos de perfil inválidos
    """
    Scenario Outline para probar múltiples casos de error 400.
    """
    * def requestPayload = { "profileType": "<invalidType>" }
    And header authorization = 'Bearer mock-token-12345'
    And header token = 'uuid-auth-token-987654321'
    And request requestPayload
    When method POST
    Then status 400

    Examples:
      | invalidType     |
      | INVALID_TYPE    |
      | UNKNOWN_TYPE    |
      | WRONG_TYPE      |
      | NOT_EXISTS      |
