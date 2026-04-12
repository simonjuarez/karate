package runners.cerbbw;

import com.intuit.karate.junit5.Karate;

public class AccountProfileRemoveListTest {

    @Karate.Test
    public Karate runAccountProfileRemoveListTests() {
        return Karate.run("classpath:features/cerbbw00/account-profile-remove-list.feature")
                .tags("@smoke");
    }
}