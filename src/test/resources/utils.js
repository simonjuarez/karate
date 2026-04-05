/**
 * Archivo de utilidades JavaScript para Karate
 * Funciones reutilizables en todos los features
 */

/**
 * Genera datos de usuario aleatorios
 */
function generateRandomUser() {
    var timestamp = Date.now();
    return {
        name: 'User ' + timestamp,
        email: 'user' + timestamp + '@test.com',
        password: 'Pass' + timestamp + '!',
        role: 'user',
        isActive: true
    };
}

/**
 * Genera datos de rol aleatorios
 */
function generateRandomRole() {
    var timestamp = Date.now();
    return {
        name: 'Role ' + timestamp,
        description: 'Description for role ' + timestamp,
        permissions: ['read', 'write'],
        level: 3,
        isActive: true
    };
}

/**
 * Genera un UUID v4 simplificado
 */
function generateUUID() {
    return 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'.replace(/[xy]/g, function(c) {
        var r = Math.random() * 16 | 0;
        var v = c === 'x' ? r : (r & 0x3 | 0x8);
        return v.toString(16);
    });
}

/**
 * Formatea una fecha a ISO string
 */
function formatDateISO(date) {
    if (!date) {
        date = new Date();
    }
    return date.toISOString();
}

/**
 * Obtiene la fecha actual en formato YYYY-MM-DD
 */
function getCurrentDate() {
    var date = new Date();
    var year = date.getFullYear();
    var month = String(date.getMonth() + 1).padStart(2, '0');
    var day = String(date.getDate()).padStart(2, '0');
    return year + '-' + month + '-' + day;
}

/**
 * Valida si un string es JSON válido
 */
function isValidJson(str) {
    try {
        JSON.parse(str);
        return true;
    } catch (e) {
        return false;
    }
}

/**
 * Espera asíncrona (usar con karate.callSingle)
 */
function waitFor(ms) {
    var start = Date.now();
    var end = start + ms;
    while (Date.now() < end) {
        // Busy wait
    }
    return true;
}

/**
 * Genera un número aleatorio entre min y max
 */
function randomBetween(min, max) {
    return Math.floor(Math.random() * (max - min + 1)) + min;
}

/**
 * Selecciona un elemento aleatorio de un array
 */
function randomElement(array) {
    if (!array || array.length === 0) {
        return null;
    }
    var index = Math.floor(Math.random() * array.length);
    return array[index];
}

/**
 * Filtra un array por una condición
 */
function filterArray(array, condition) {
    if (!array) return [];
    return array.filter(function(item) {
        return condition(item);
    });
}

/**
 * Busca un elemento en un array
 */
function findInArray(array, key, value) {
    if (!array) return null;
    for (var i = 0; i < array.length; i++) {
        if (array[i][key] === value) {
            return array[i];
        }
    }
    return null;
}

/**
 * Cuenta elementos que cumplen una condición
 */
function countBy(array, key, value) {
    if (!array) return 0;
    var count = 0;
    for (var i = 0; i < array.length; i++) {
        if (array[i][key] === value) {
            count++;
        }
    }
    return count;
}

/**
 * Agrupa un array por una propiedad
 */
function groupBy(array, key) {
    if (!array) return {};
    var groups = {};
    for (var i = 0; i < array.length; i++) {
        var item = array[i];
        var groupKey = item[key];
        if (!groups[groupKey]) {
            groups[groupKey] = [];
        }
        groups[groupKey].push(item);
    }
    return groups;
}

/**
 * Convierte un objeto a query string
 */
function toQueryString(params) {
    if (!params) return '';
    var parts = [];
    for (var key in params) {
        if (params.hasOwnProperty(key) && params[key] !== null && params[key] !== undefined) {
            parts.push(encodeURIComponent(key) + '=' + encodeURIComponent(params[key]));
        }
    }
    return parts.length > 0 ? '?' + parts.join('&') : '';
}

/**
 * Merge de objetos profundo
 */
function deepMerge(target, source) {
    for (var key in source) {
        if (source.hasOwnProperty(key)) {
            if (typeof source[key] === 'object' && source[key] !== null && !Array.isArray(source[key])) {
                if (!target[key]) {
                    target[key] = {};
                }
                deepMerge(target[key], source[key]);
            } else {
                target[key] = source[key];
            }
        }
    }
    return target;
}

/**
 * Valida estructura de respuesta de error
 */
function validateErrorStructure(response, expectedError) {
    if (!response) return false;
    if (!response.error) return false;
    if (expectedError && response.error !== expectedError) return false;
    if (!response.message) return false;
    return true;
}

/**
 * Crea un objeto de paginación esperado
 */
function createExpectedPagination(page, limit, total) {
    return {
        page: page,
        limit: limit,
        total: total,
        totalPages: Math.ceil(total / limit)
    };
}
