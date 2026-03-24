trigger LeadTrigger on Lead (after update) {
    LeadTriggerHandler.handleAfterUpdate(Trigger.new, Trigger.oldMap);
}
