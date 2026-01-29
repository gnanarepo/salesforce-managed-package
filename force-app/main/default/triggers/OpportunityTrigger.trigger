trigger OpportunityTrigger on Opportunity (
    after insert, after update, after delete
) {

    if (Trigger.isInsert) {
        OpportunityEventHandler.handle(
            Trigger.new,
            null,
            'INSERT'
        );
    }

    if (Trigger.isUpdate) {
        OpportunityEventHandler.handle(
            Trigger.new,
            Trigger.oldMap,
            'UPDATE'
        );
    }

    if (Trigger.isDelete) {
        OpportunityEventHandler.handle(
            null,
            Trigger.oldMap,
            'DELETE'
        );
    }
}