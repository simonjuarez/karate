# Guía de Mejores Prácticas - Karate Framework

## 🎯 Resumen de Mejoras Implementadas

Este documento presenta las mejores prácticas para crear features de Karate más mantenibles, legibles y profesionales.

---

## 1. 📝 Documentación del Feature

### ✅ SIEMPRE incluye:
- Descripción del endpoint (ruta, método, autenticación)
- Códigos de respuesta esperados
- Precondiciones necesarias

```gherkin
Feature: Account Profile API - Obtener perfil de cuenta
  """
  Documentación del API:
  ======================
  - Endpoint: /v1/account-profile/get
  - Método: POST
  - Autenticación: Bearer Token

  Códigos de respuesta:
  - 200: OK
  - 400: Bad Request
  - 401: Unauthorized
  """
```

---

## 2. 🏷️ Sistema de Tags Estandarizado

### Prefijos obligatorios:

| Tag | Uso | Ejemplo |
|-----|-----|---------|
| `@api-` | API específica | `@api-account-profile` |
| `@smoke` | Tests rápidos | `@smoke` |
| `@regression` | Suite completa | `@regression` |
| `@positive` | Casos exitosos | `@positive` |
| `@negative` | Casos de error | `@negative` |
| `@security` | Tests de auth | `@security` |
| `@parametrized` | Scenario Outline | `@parametrized` |
| `@priority-high` | Críticos negocio | `@priority-high` |
| `@owner-` | Equipo responsable | `@owner-backend` |
| `@slow` | Tests > 30s | `@slow` |

### Formato de tags por escenario:
```gherkin
@positive @case-001 @smoke @api-account-profile
Scenario: Descripción breve del caso
```

---

## 3. 🔄 Uso de Background

### ✅ Correcto:
```gherkin
Background: Configuración base
  Given url baseUrls.cerbbw00
  And path '/v1/endpoint'
  And header Content-Type = 'application/json'
```

### ❌ Evitar:
```gherkin
# NO incluir headers de autenticación que varían por escenario
And header authorization = 'Bearer token-fijo'
```

---

## 4. 📋 Definición de Datos

### ✅ Usar * def para datos reutilizables:
```gherkin
* def authToken = 'Bearer mock-token-12345'
* def requestPayload = { "id": "96580" }
And header authorization = authToken
And request requestPayload
```

### ✅ Usar multiline strings para JSON complejos:
```gherkin
* def requestPayload =
  """
  {
    "idYapeAccountLegacy": "96580",
    "profileType": "YAPE_DEFAULT",
    "metadata": {
      "timestamp": "2024-01-01T00:00:00Z",
      "device": "mobile"
    }
  }
  """
```

---

## 5. 🔀 Scenario Outline vs Scenario

### ✅ Usar Scenario Outline cuando:
- Mismo paso con diferentes datos
- Validar múltiples valores de entrada
- Reducir código duplicado

```gherkin
Scenario Outline: Obtener perfil para diferentes IDs
  * def requestPayload = { "idYapeAccountLegacy": "<idAccount>" }
  When method POST
  Then status 200

  Examples:
    | idAccount |
    | 96580     |
    | 96581     |
    | 96582     |
```

### ✅ Usar Scenario independiente cuando:
- Lógica de prueba diferente
- Steps completamente distintos
- Necesitas variables específicas por caso

---

## 6. ✅ Validaciones Robustas

### Tipos de match:

| Match | Uso | Ejemplo |
|-------|-----|---------|
| `#string` | Es string | `And match response.error == '#string'` |
| `#number` | Es número | `And match response.id == '#number'` |
| `#boolean` | Es booleano | `And match response.active == '#boolean'` |
| `#array` | Es array | `And match response.items == '#array'` |
| `#object` | Es objeto | `And match response == '#object'` |
| `#regex` | Regex match | `And match response.type == '#regex (YAPE_.*)'` |
| `#notnull` | No es null | `And match response.token == '#notnull'` |
| `#ignore` | Ignorar campo | `And match response == { id: '#ignore', name: 'test' }` |

---

## 7. 📊 Nomenclatura de Casos

### Formato recomendado:
```
@case-XXX @tipo-descripcion

Ejemplos:
@case-001 @positive @smoke - Obtener perfil exitoso
@case-010 @negative - Error 400 con payload inválido
@case-020 @security - Error 401 sin token
@case-030 @parametrized - Datos múltiples
```

---

## 8. 🏗️ Estructura de Carpetas Recomendada

```
src/test/java/features/
├── account-profile/
│   ├── account-profile-options.feature
│   └── account-profile-get.feature
├── user-management/
│   ├── user-create.feature
│   ├── user-update.feature
│   └── user-delete.feature
└── shared/
    ├── authentication.feature
    └── common-scenarios.feature
```

### Naming:
- Usar kebab-case: `account-profile.feature`
- Incluir versión si aplica: `account-profile-v1.feature`
- grouping por dominio: `cerbbw00/account-profile.feature`

---

## 9. 📖 Comments y Documentación

### En cada Scenario:
```gherkin
@positive @case-001
Scenario: Obtener perfil de cuenta por defecto
  """
  Verifica que al enviar un idYapeAccountLegacy válido se obtenga
  el perfil por defecto exitosamente.

  Precondiciones:
  - Token de autenticación válido
  - idYapeAccountLegacy existente en BD

  Datos de prueba:
  - idYapeAccountLegacy: 96580
  """
```

---

## 10. 🚀 Ejecución con Tags

### Comandos útiles:
```bash
# Solo smoke tests
mvn test -Dkarate.options="--tags @smoke"

# Excluir tests lentos
mvn test -Dkarate.options="--tags ~@slow"

# Múltiples tags (AND)
mvn test -Dkarate.options="--tags @regression,@positive"

# Múltiples tags (OR)
mvn test -Dkarate.options="--tags @smoke"
```

---

## 📝 Resumen de Mejoras Clave

| Área | Antes | Ahora |
|------|-------|-------|
| Documentación | Mínima | Completa con spec |
| Tags | `@case0` | `@case-001 @positive @smoke` |
| URLs | Hardcodeadas | Usar `baseUrls` + `path` |
| Datos | Inline | `* def` reutilizables |
| Escenarios | Duplicados | `Scenario Outline` |
| Validaciones | Básicas | `#regex`, `#ignore`, etc |
| Comments | Casi ninguno | Docstrings en cada scenario |
