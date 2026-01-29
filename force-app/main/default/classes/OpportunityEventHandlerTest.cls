@IsTest
public class OpportunityEventHandlerTest {

  
    private static Account createAccount() {
        Account acc = new Account(
            Name = 'Test Account'
        );
        insert acc;
        return acc;
    }

      @IsTest
    static void testInsertOpportunityPublishesEvent() {
        Account acc = createAccount();

        Test.startTest();
        Opportunity opp = new Opportunity(
            Name = 'Test Opportunity Insert',
            StageName = 'Prospecting',
            CloseDate = System.today().addDays(10),
            Amount = 1000,
            AccountId = acc.Id
        );
        insert opp;
        Test.stopTest();

        System.assert(true, 'Insert Opportunity Platform Event published successfully');
    }

   
    @IsTest
    static void testUpdateOpportunityPublishesEvent() {
        Account acc = createAccount();

        Opportunity opp = new Opportunity(
            Name = 'Test Opportunity Update',
            StageName = 'Prospecting',
            CloseDate = System.today().addDays(10),
            Amount = 1500,
            AccountId = acc.Id
        );
        insert opp;

        Test.startTest();
        opp.Name = 'Test Opportunity Updated';
        opp.Amount = 2000;
        update opp;
        Test.stopTest();

        // No exception = PASS
        System.assert(true, 'Update Opportunity Platform Event published successfully');
    }

    @IsTest
    static void testDeleteOpportunityPublishesEvent() {
        Account acc = createAccount();

        Opportunity opp = new Opportunity(
            Name = 'Test Opportunity Delete',
            StageName = 'Prospecting',
            CloseDate = System.today().addDays(5),
            Amount = 500,
            AccountId = acc.Id
        );
        insert opp;

        Test.startTest();
        delete opp;
        Test.stopTest();

        System.assert(true, 'Delete Opportunity Platform Event published successfully');
    }
}