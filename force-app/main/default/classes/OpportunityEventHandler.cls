public class OpportunityEventHandler {

    public static void handle(
        List<Opportunity> newList,
        Map<Id, Opportunity> oldMap,
        String operationType
    ) {
        List<Opportunity_CRUD__e> eventList = new List<Opportunity_CRUD__e>();

        if (operationType == 'INSERT' || operationType == 'UPDATE') {
            for (Opportunity opp : newList) {
                eventList.add(new Opportunity_CRUD__e(
                    Change_Type__c = operationType,
                    OpportunityId__c = opp.Id,
                    Amount__c = opp.Amount,
                    StageName__c = opp.StageName,
                    Time_Stamp__c = System.now(),
                    Changed_By__c = UserInfo.getUserId()
                ));
            }
        }

        if (operationType == 'DELETE') {
            for (Opportunity opp : oldMap.values()) {
                eventList.add(new Opportunity_CRUD__e(
                    Change_Type__c = 'DELETE',
                    OpportunityId__c = opp.Id,
                    Time_Stamp__c = System.now(),
                    Changed_By__c = UserInfo.getUserId()
                ));
            }
        }

        if (!eventList.isEmpty()) {
            EventBus.publish(eventList);
        }
    }
}