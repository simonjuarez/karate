# 🥋 Karate API Automation Framework

Framework completo de automatización BDD para APIs REST usando **Karate Framework**. Diseñado para probar operaciones CRUD de APIs de Usuarios y Roles.

## 📋 Tabla de Contenidos

- [Características](#-características)
- [Estructura del Proyecto](#-estructura-del-proyecto)
- [Requisitos Previos](#-requisitos-previos)
- [Instalación](#-instalación)
- [Configuración](#-configuración)
- [Ejecución de Pruebas](#-ejecución-de-pruebas)
- [Estructura de Features BDD](#-estructura-de-features-bdd)
- [Tags y Organización](#-tags-y-organización)
- [Datos de Prueba](#-datos-de-prueba)
- [Reportes](#-reportes)
- [Mejores Prácticas](#-mejores-prácticas)
- [Ejemplos de Uso](#-ejemplos-de-uso)

---

## ✨ Características

- **Framework BDD**: Tests escritos en lenguaje Gherkin con sintaxis Karate
- **CRUD Completo**: Escenarios para Create, Read, Update y Delete
- **Múltiples Ambientes**: Soporte para dev, qa, staging y production
- **Tests Paralelos**: Ejecución en paralelo para mayor velocidad
- **Reportes HTML**: Reportes detallados con timeline y métricas
- **Datos Parametrizados**: Archivos JSON para datos de prueba
- **Utilidades Reutilizables**: Clases Java y funciones JS para helpers
- **Validaciones Robustas**: Matchers flexibles y validaciones completas
- **Integración CI/CD**: Listo para pipelines de integración continua

---

## 📁 Estructura del Proyecto

```
karate-api-framework/
├── pom.xml                              # Configuración Maven
├── package.json                         # Scripts npm para ejecución
├── README.md                            # Documentación
│
├── src/
│   └── test/
│       ├── java/
│       │   ├── runners/                 # Runners de JUnit5
│       │   │   ├── TestRunner.java      # Runner principal
│       │   │   ├── UsersRunner.java     # Runner de usuarios
│       │   │   ├── RolesRunner.java     # Runner de roles
│       │   │   ├── SmokeRunner.java     # Smoke tests
│       │   │   ├── RegressionRunner.java # Regression tests
│       │   │   └── SecurityRunner.java  # Security tests
│       │   │
│       │   └── utils/                   # Utilidades Java
│       │       ├── ApiUtils.java        # Helpers de API
│       │       ├── ConfigManager.java   # Gestión de configuración
│       │       └── ResponseValidator.java # Validadores de respuesta
│       │
│       └── resources/
│           ├── karate-config.js         # Configuración global Karate
│           ├── utils.js                 # Utilidades JavaScript
│           ├── config.properties        # Propiedades de ambiente
│           ├── logback-test.xml         # Configuración de logging
│           │
│           ├── features/
│           │   ├── users/
│           │   │   ├── users-crud.feature      # CRUD de usuarios
│           │   │   └── create-user.feature     # Feature reutilizable
│           │   │
│           │   └── roles/
│           │       ├── roles-crud.feature      # CRUD de roles
│           │       └── create-role.feature     # Feature reutilizable
│           │
│           └── data/
│               ├── users/               # Datos de prueba usuarios
│               │   ├── create-user-valid.json
│               │   ├── create-user-admin.json
│               │   ├── create-user-invalid-email.json
│               │   ├── create-user-missing-fields.json
│               │   ├── update-user-partial.json
│               │   └── update-user-full.json
│               │
│               └── roles/               # Datos de prueba roles
│                   ├── create-role-admin.json
│                   ├── create-role-user.json
│                   ├── create-role-supervisor.json
│                   ├── create-role-no-permissions.json
│                   ├── update-role-partial.json
│                   └── update-role-full.json
│
├── logs/                                # Logs de ejecución
└── target/
    └── karate-reports/                  # Reportes HTML generados
```

---

## 🔧 Requisitos Previos

- **Java 17+**: JDK instalado y configurado
- **Maven 3.8+**: Para gestión de dependencias
- **Node.js 18+** (opcional): Para scripts npm

Verificar instalación:
```bash
java -version
mvn -version
```

---

## 📥 Instalación

1. **Clonar o copiar el proyecto**:
```bash
cd karate-api-framework
```

2. **Descargar dependencias**:
```bash
mvn clean install
```

3. **Verificar instalación**:
```bash
mvn test -Dtest=SmokeRunner -Dkarate.env=dev
```

---

## ⚙️ Configuración

### Ambientes

El framework soporta múltiples ambientes configurados en `karate-config.js`:

| Ambiente | URL Base | Descripción |
|----------|----------|-------------|
| `dev` | `http://localhost:3000/api` | Desarrollo local |
| `qa` | `https://qa-api.example.com/api` | QA/Testing |
| `staging` | `https://staging-api.example.com/api` | Pre-producción |
| `prod` | `https://api.example.com/api` | Producción |

### Ejecutar en ambiente específico:

```bash
# Ambiente dev (por defecto)
mvn test

# Ambiente QA
mvn test -Dkarate.env=qa

# Ambiente Staging
mvn test -Dkarate.env=staging
```

### Variables de Configuración

Editar `src/test/resources/config.properties`:

```properties
# Ambiente
karate.env=dev

# Timeouts
connect.timeout=30000
read.timeout=30000

# Credenciales de prueba
test.user.email=test@example.com
test.user.password=TestPassword123!
```

---

## 🚀 Ejecución de Pruebas

### Comandos Maven

```bash
# Ejecutar todas las pruebas
mvn test

# Ejecutar solo tests de usuarios
mvn test -Dtest=UsersRunner

# Ejecutar solo tests de roles
mvn test -Dtest=RolesRunner

# Ejecutar smoke tests
mvn test -Dtest=SmokeRunner

# Ejecutar regression tests
mvn test -Dtest=RegressionRunner

# Ejecutar security tests
mvn test -Dtest=SecurityRunner

# Ejecutar con tags específicos
mvn test -Dkarate.options="--tags @smoke"

# Ejecutar excluyendo tags
mvn test -Dkarate.options="--tags ~@ignore"

# Ejecutar con perfil Maven
mvn test -Psmoke
mvn test -Pregression
mvn test -Pci
```

### Comandos npm (opcional)

```bash
# Instalar dependencias npm
npm install

# Ejecutar tests
npm test

# Ejecutar smoke tests
npm run test:smoke

# Ejecutar regression tests
npm run test:regression

# Ejecutar en ambiente específico
npm run test:qa
npm run test:staging

# Abrir reportes
npm run report
```

---

## 📝 Estructura de Features BDD

### Sintaxis Básica

```gherkin
@users @crud @api
Feature: CRUD Operations for Users API
  Como administrador del sistema
  Quiero gestionar usuarios mediante la API
  Para mantener actualizada la información de usuarios

  Background:
    Given url baseUrl
    And header Content-Type = 'application/json'

  @smoke @create @positive
  Scenario: Crear un nuevo usuario con datos válidos
    Given path 'users'
    And request read('data/users/create-user-valid.json')
    When method POST
    Then status 201
    And match response contains { id: '#number', name: '#string' }
```

### Operaciones CRUD

#### CREATE (POST)
```gherkin
Scenario: Crear usuario
  Given path 'users'
  And request { name: 'Juan', email: 'juan@test.com' }
  When method POST
  Then status 201
  And match response.id == '#number'
```

#### READ (GET)
```gherkin
Scenario: Obtener usuario por ID
  Given path 'users', userId
  When method GET
  Then status 200
  And match response.name == 'Juan'
```

#### UPDATE (PUT/PATCH)
```gherkin
Scenario: Actualizar usuario
  Given path 'users', userId
  And request { name: 'Juan Actualizado' }
  When method PATCH
  Then status 200
  And match response.name == 'Juan Actualizado'
```

#### DELETE
```gherkin
Scenario: Eliminar usuario
  Given path 'users', userId
  When method DELETE
  Then status 204
```

---

## 🏷️ Tags y Organización

### Tags Disponibles

| Tag | Descripción | Uso |
|-----|-------------|-----|
| `@users` | Tests de usuarios | Organización |
| `@roles` | Tests de roles | Organización |
| `@crud` | Operaciones CRUD | Organización |
| `@api` | Tests de API | Organización |
| `@smoke` | Smoke tests | Críticos básicos |
| `@regression` | Regression tests | Funcionalidad completa |
| `@security` | Security tests | Autenticación/Autorización |
| `@positive` | Casos positivos | Testing positivo |
| `@negative` | Casos negativos | Testing negativo |
| `@validation` | Validaciones | Validación de datos |
| `@integration` | Integración | Flujos entre módulos |
| `@ignore` | Ignorar | No ejecutar |
| `@wip` | Work in progress | En desarrollo |

### Filtrar por Tags

```bash
# Solo smoke tests
mvn test -Dkarate.options="--tags @smoke"

# Smoke y regression
mvn test -Dkarate.options="--tags @smoke,@regression"

# Excluir ignore y wip
mvn test -Dkarate.options="--tags ~@ignore,~@wip"

# Solo tests positivos de usuarios
mvn test -Dkarate.options="--tags @users && @positive"
```

---

## 📊 Datos de Prueba

### Estructura de Archivos JSON

**Usuario Válido** (`data/users/create-user-valid.json`):
```json
{
  "name": "Juan García",
  "email": "juan.garcia@example.com",
  "password": "SecurePass123!",
  "role": "user",
  "department": "Engineering",
  "isActive": true
}
```

**Rol Válido** (`data/roles/create-role-admin.json`):
```json
{
  "name": "Administrador",
  "description": "Rol con todos los permisos del sistema",
  "permissions": ["create", "read", "update", "delete", "manage_users", "manage_roles"],
  "level": 1,
  "isActive": true
}
```

### Usar Datos en Features

```gherkin
# Leer desde archivo
And request read('data/users/create-user-valid.json')

# Datos inline
And request { name: 'Test', email: 'test@test.com' }

# Usar variable
* def user = { name: 'Dynamic User', email: utils.generateRandomEmail() }
And request user
```

---

## 📈 Reportes

### Ubicación de Reportes

Los reportes se generan en:
```
target/karate-reports/karate-summary.html
```

### Ver Reportes

```bash
# Abrir reporte principal
open target/karate-reports/karate-summary.html

# En Linux
xdg-open target/karate-reports/karate-summary.html

# En Windows
start target/karate-reports/karate-summary.html
```

### Contenido de Reportes

- **Resumen ejecutivo**: Pass/Fail counts
- **Timeline**: Duración de cada test
- **Detalles**: Request/Response completos
- **Errores**: Stack traces y mensajes de error
- **Métricas**: Tiempo promedio, min, max

### Configurar Reportes

En `karate-config.js`:
```javascript
config.report = {
    showLog: true,
    showAllSteps: true,
    showTimeline: true
};
```

---

## 💡 Mejores Prácticas

### 1. Organización de Features
- Un feature por módulo/recurso
- Background para configuración común
- Nombres descriptivos en español o inglés

### 2. Uso de Tags
- Siempre incluir tag de módulo (`@users`, `@roles`)
- Usar tags de tipo (`@smoke`, `@regression`)
- Tag `@ignore` para tests pendientes

### 3. Datos de Prueba
- Usar archivos JSON externos
- No hardcodear datos sensibles
- Usar funciones para datos dinámicos

### 4. Validaciones
- Validar status code siempre
- Usar matchers flexibles (`#string`, `#number`)
- Validar estructura completa de respuesta

### 5. Mantenibilidad
- Crear features reutilizables
- Usar utilidades comunes
- Documentar escenarios complejos

---

## 📚 Ejemplos de Uso

### Ejemplo 1: Test Básico

```gherkin
@users @smoke
Scenario: Obtener lista de usuarios
  Given path 'users'
  When method GET
  Then status 200
  And match response == '#array'
  And assert response.length >= 1
```

### Ejemplo 2: Test con Datos Dinámicos

```gherkin
@users @create
Scenario: Crear usuario con email dinámico
  * def utils = Java.type('utils.ApiUtils')
  * def email = utils.generateRandomEmail()
  
  Given path 'users'
  And request { name: 'Dynamic User', email: '#(email)', role: 'user' }
  When method POST
  Then status 201
  And match response.email == email
```

### Ejemplo 3: Test con Validación Compleja

```gherkin
@roles @validation
Scenario: Validar estructura de rol
  Given path 'roles', roleId
  When method GET
  Then status 200
  And match response == 
    '''
    {
      id: '#number',
      name: '#string',
      description: '#string',
      permissions: '#array',
      level: '#number',
      isActive: '#boolean',
      createdAt: '#string'
    }
    '''
```

### Ejemplo 4: Test de Integración

```gherkin
@integration @users-roles
Scenario: Flujo completo - crear rol y asignar a usuario
  # 1. Crear rol
  Given path 'roles'
  And request { name: 'QA Tester', permissions: ['read', 'write'] }
  When method POST
  Then status 201
  * def roleId = response.id
  
  # 2. Crear usuario con ese rol
  Given path 'users'
  And request { name: 'QA User', email: 'qa@test.com', role: '#(roleId)' }
  When method POST
  Then status 201
  And match response.role == roleId
```

### Ejemplo 5: Manejo de Errores

```gherkin
@negative @validation
Scenario: Manejar error de recurso no encontrado
  Given path 'users', 99999999
  When method GET
  Then status 404
  And match response == 
    '''
    {
      error: 'RESOURCE_NOT_FOUND',
      message: '#string'
    }
    '''
  And match response.message contains 'not found'
```

---

## 🔗 Recursos Adicionales

- [Documentación Oficial de Karate](https://github.com/karatelabs/karate)
- [Karate DSL Reference](https://github.com/karatelabs/karate#karate-dsl)
- [Gherkin Syntax](https://cucumber.io/docs/gherkin/reference/)
- [Maven Surefire Plugin](https://maven.apache.org/surefire/maven-surefire-plugin/)

---

## 👥 Autor

Framework de Automatización desarrollado para pruebas de APIs REST.

---

## 📄 Licencia

Este proyecto es de uso interno para automatización de pruebas.
