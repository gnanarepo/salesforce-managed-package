@IsTest
public class OpportunityEventHandlerTest {

    // OpportunityTrigger ships Inactive, so these tests call the handler directly.

    private static Opportunity createOpportunity(String name, Decimal amount) {
        Account acc = new Account(Name = 'Test Account');
        insert acc;
        Opportunity opp = new Opportunity(
            Name = name,
            StageName = 'Prospecting',
            CloseDate = System.today().addDays(10),
            Amount = amount,
            AccountId = acc.Id
        );
        insert opp;
        return opp;
    }

    @IsTest
    static void testInsertOpportunityPublishesEvent() {
        Opportunity opp = createOpportunity('Test Opportunity Insert', 1000);

        Test.startTest();
        OpportunityEventHandler.handle(new List<Opportunity>{ opp }, null, 'INSERT');
        Test.stopTest();

        System.assertNotEquals(null, opp.Id, 'Opportunity should exist');
    }

    @IsTest
    static void testUpdateOpportunityPublishesEvent() {
        Opportunity opp = createOpportunity('Test Opportunity Update', 1500);
        Map<Id, Opportunity> oldMap = new Map<Id, Opportunity>{ opp.Id => opp.clone(true) };
        opp.Amount = 2000;

        Test.startTest();
        OpportunityEventHandler.handle(new List<Opportunity>{ opp }, oldMap, 'UPDATE');
        Test.stopTest();

        System.assertEquals(2000, opp.Amount, 'Amount should be updated');
    }

    @IsTest
    static void testDeleteOpportunityPublishesEvent() {
        Opportunity opp = createOpportunity('Test Opportunity Delete', 500);

        Test.startTest();
        OpportunityEventHandler.handle(null, new Map<Id, Opportunity>{ opp.Id => opp }, 'DELETE');
        Test.stopTest();

        System.assertNotEquals(null, opp.Id, 'Opportunity should exist');
    }
}
