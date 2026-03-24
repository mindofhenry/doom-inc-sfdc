public class LeadTriggerHandler {

    public static void handleAfterUpdate(List<Lead> newLeads, Map<Id, Lead> oldMap) {
        List<Task> tasksToCreate = new List<Task>();

        for (Lead lead : newLeads) {
            Lead oldLead = oldMap.get(lead.Id);

            if (lead.IsConverted && !oldLead.IsConverted && lead.ConvertedContactId != null) {
                tasksToCreate.add(new Task(
                    Subject      = 'Post-Conversion Follow-Up — Schedule Discovery Call',
                    Status       = 'Not Started',
                    Priority     = 'High',
                    ActivityDate = Date.today().addDays(3),
                    OwnerId      = lead.OwnerId,
                    WhoId        = lead.ConvertedContactId
                ));
            }
        }

        if (!tasksToCreate.isEmpty()) {
            insert tasksToCreate;
        }
    }
}
