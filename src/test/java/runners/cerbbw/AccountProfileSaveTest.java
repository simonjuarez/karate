package runners.cerbbw;

import com.intuit.karate.junit5.Karate;

public class AccountProfileSaveTest {

    @Karate.Test
    public Karate runAccountProfileSaveTests() {
        return Karate.run("classpath:features/cerbbw00/account-profile-save.feature")
                .tags("@smoke");
    }
}
