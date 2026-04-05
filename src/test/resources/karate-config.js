/**
 * Karate Global Configuration
 * Este archivo contiene la configuración global para todas las pruebas del framework
 */

function fn() {
    var env = karate.env || 'dev';
    karate.log('Ejecutando en ambiente:', env);

    var config = {
        // Configuración base del ambiente
        env: env,
        
        // Timeouts y reintentos
        connectTimeout: 30000,
        readTimeout: 30000,
        retryCount: 3,
        retryInterval: 1000,
        
        // Configuración de reportes
        report: {
            showLog: true,
            showAllSteps: true,
            showTimeline: true
        },

        // Headers por defecto
        defaultHeaders: {
            'Content-Type': 'application/json',
            'Accept': 'application/json'
        },

        // Funciones de utilidad globales
        utils: {
            // Generar timestamp actual
            getTimestamp: function() {
                return new Date().toISOString();
            },
            
            // Generar ID aleatorio
            generateRandomId: function() {
                return Math.floor(Math.random() * 100000) + 1;
            },
            
            // Generar email aleatorio
            generateRandomEmail: function() {
                var timestamp = Date.now();
                return 'user' + timestamp + '@test.com';
            },
            
            // Generar string aleatorio
            generateRandomString: function(length) {
                var chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
                var result = '';
                for (var i = 0; i < length; i++) {
                    result += chars.charAt(Math.floor(Math.random() * chars.length));
                }
                return result;
            },

            // Validar formato de email
            isValidEmail: function(email) {
                var emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                return emailRegex.test(email);
            },

            // Validar formato JSON
            isValidJson: function(str) {
                try {
                    JSON.parse(str);
                    return true;
                } catch (e) {
                    return false;
                }
            },

            // Esperar un tiempo determinado
            sleep: function(ms) {
                java.lang.Thread.sleep(ms);
            },

            // Formatear fecha
            formatDate: function(date, format) {
                var sdf = new java.text.SimpleDateFormat(format);
                return sdf.format(date);
            }
        },

        // Datos de prueba reutilizables
        testData: {
            defaultUser: {
                name: 'Usuario Test',
                email: 'test@example.com',
                password: 'TestPassword123!',
                role: 'user'
            },
            defaultRole: {
                name: 'Role Test',
                description: 'Rol de prueba para automatización',
                permissions: ['read', 'write']
            },
            adminUser: {
                name: 'Admin User',
                email: 'admin@example.com',
                password: 'AdminPassword123!',
                role: 'admin'
            }
        }
    };

    // Configuraciones específicas por ambiente
    if (env === 'dev') {
        config.baseUrl = 'http://localhost:3008/api';
        config.dbUrl = 'jdbc:h2:mem:testdb';
        config.showLogs = true;
        config.logLevel = 'DEBUG';
    } else if (env === 'qa') {
        config.baseUrl = 'https://qa-api.example.com/api';
        config.dbUrl = 'jdbc:postgresql://qa-db:5432/testdb';
        config.showLogs = true;
        config.logLevel = 'INFO';
    } else if (env === 'staging') {
        config.baseUrl = 'https://staging-api.example.com/api';
        config.dbUrl = 'jdbc:postgresql://staging-db:5432/testdb';
        config.showLogs = false;
        config.logLevel = 'WARN';
    } else if (env === 'prod') {
        config.baseUrl = 'https://api.example.com/api';
        config.dbUrl = 'jdbc:postgresql://prod-db:5432/testdb';
        config.showLogs = false;
        config.logLevel = 'ERROR';
        // En producción, no permitir eliminar datos
        config.allowDelete = false;
    }

    // Configurar timeouts de HTTP client
    karate.configure('connectTimeout', config.connectTimeout);
    karate.configure('readTimeout', config.readTimeout);
    karate.configure('followRedirects', true);
    karate.configure('ssl', true);

    // Configurar reportes
    karate.configure('report', config.report);

    // Hook para loggear cada request
    karate.configure('logPrettyRequest', config.showLogs);
    karate.configure('logPrettyResponse', config.showLogs);

    return config;
}
