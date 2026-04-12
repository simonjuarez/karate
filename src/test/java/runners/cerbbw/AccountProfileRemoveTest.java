package runners.cerbbw;

import com.intuit.karate.junit5.Karate;

public class AccountProfileRemoveTest {

    @Karate.Test
    public Karate runAccountProfileRemoveTests() {
        return Karate.run("classpath:features/cerbbw00/account-profile-remove.feature")
                .tags("@smoke");
    }
}