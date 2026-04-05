package runners;

import com.intuit.karate.junit5.Karate;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.AfterAll;

/**
 * Runner principal para ejecutar todas las pruebas del framework.
 * Ejecuta todos los archivos .feature del proyecto.
 * 
 * Uso:
 * - mvn test -Dtest=TestRunner
 * - mvn test (ejecuta todos los runners por defecto)
 */
public class TestRunner {

    @BeforeAll
    static void beforeAll() {
        System.out.println("========================================");
        System.out.println("Iniciando suite de pruebas Karate API");
        System.out.println("Ambiente: " + System.getProperty("karate.env", "dev"));
        System.out.println("========================================");
    }

    @AfterAll
    static void afterAll() {
        System.out.println("========================================");
        System.out.println("Suite de pruebas completada");
        System.out.println("Revisar reportes en: target/karate-reports/");
        System.out.println("========================================");
    }

    @Karate.Test
    Karate runAllTests() {
        return Karate.run()
                .relativeTo(getClass())
                .path("classpath:features")
                .outputCucumberJson(true)
                .outputHtmlReport(true)
                .tags("~@ignore");
    }
}
