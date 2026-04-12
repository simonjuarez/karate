package runners.cerbbw;

import com.intuit.karate.junit5.Karate;

public class AccountProfileTest {

    @Karate.Test
    public Karate runAccountProfileTests() {
        return Karate.run("classpath:features/cerbbw00/account-profile.feature")
                .tags("@smoke");
    }
}