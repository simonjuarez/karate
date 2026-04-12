/**
 * Karate Configuration con 5 dominios por ambiente
 * Este archivo contiene la configuración global para todas las pruebas del framework
 */
// http://cerbbw00:4038/cm-bs-accprf-v1/business/account-profile/v1/get

function fn() {
    var env = 'dev';
    
    // Definir URLs por dominio y ambiente
    var domains = {
        cerbbw00: {
            dev: 'http://localhost:3008',
            qa: 'http://cerbbw00',
            staging: 'https://staging-cerbbw00.example.com'
        }
    };

    var config = {
        env: env,
        
        // URL base directa (para usar en features como #baseUrl)
        baseUrl: domains.cerbbw00[env],
        
        // URLs de cada dominio para el ambiente actual
        baseUrls: {
            cerbbw00: domains.cerbbw00[env]
        },
        
        // Configuración de timeouts
        connectTimeout: 30000,
        readTimeout: 30000,
        
        // Headers por defecto
        defaultHeaders: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
            // Headers especiales del servicio
            'channel': 'API',
            'authorization': 'Bearer mock-token-12345',
            'token': 'uuid-auth-token-987654321'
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
        }
    };

    karate.log('========================================');
    karate.log('Ambiente:', env);
    karate.log('URLs configuradas:', JSON.stringify(config.baseUrl));
    karate.log('========================================');

    return config;
}
