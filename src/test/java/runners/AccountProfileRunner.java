package runners;

import com.intuit.karate.junit5.Karate;
import org.junit.jupiter.api.Test;

public class AccountProfileRunner {

    @Test
    @Karate.Test
    public Karate runAccountProfileTests() {
        return Karate.run("classpath:features/account-profile/account-profile.feature")
                .tags("@smoke");
    }
}
