@isTest
private class LeadTriggerHandlerTest {

    @TestSetup
    static void makeData() {
        Lead lead = new Lead(
            FirstName    = 'Test',
            LastName     = 'Lead',
            Company      = 'DOOM Inc Test',
            Email        = 'test.lead@doom-inc-test.com',
            Status       = 'Open - Not Contacted'
        );
        insert lead;
    }

    @isTest
    static void testConversionCreatesTask() {
        Lead lead = [SELECT Id, OwnerId FROM Lead WHERE LastName = 'Lead' LIMIT 1];

        // Convert the lead
        Database.LeadConvert lc = new Database.LeadConvert();
        lc.setLeadId(lead.Id);
        lc.setDoNotCreateOpportunity(true);
        lc.setConvertedStatus(getConvertedStatus());

        Test.startTest();
        Database.LeadConvertResult lcr = Database.convertLead(lc);
        Test.stopTest();

        System.assert(lcr.isSuccess(), 'Lead conversion should succeed');

        // Verify the Task was created on the converted Contact
        Id contactId = lcr.getContactId();
        List<Task> tasks = [
            SELECT Subject, Status, Priority, ActivityDate, OwnerId, WhoId
            FROM Task
            WHERE WhoId = :contactId
        ];

        System.assertEquals(1, tasks.size(), 'Exactly one follow-up Task should be created');

        Task t = tasks[0];
        System.assertEquals('Post-Conversion Follow-Up — Schedule Discovery Call', t.Subject);
        System.assertEquals('Not Started', t.Status);
        System.assertEquals('High', t.Priority);
        System.assertEquals(Date.today().addDays(3), t.ActivityDate);
        System.assertEquals(lead.OwnerId, t.OwnerId);
        System.assertEquals(contactId, t.WhoId);
    }

    @isTest
    static void testNoTaskWhenNotConverted() {
        Lead lead = [SELECT Id FROM Lead WHERE LastName = 'Lead' LIMIT 1];

        // Just update a field — no conversion
        lead.Company = 'Updated Company';
        Test.startTest();
        update lead;
        Test.stopTest();

        List<Task> tasks = [SELECT Id FROM Task WHERE Subject = 'Post-Conversion Follow-Up — Schedule Discovery Call'];
        System.assertEquals(0, tasks.size(), 'No Task should be created for a non-conversion update');
    }

    @isTest
    static void testAlreadyConvertedLeadNotDuplicated() {
        Lead lead = [SELECT Id FROM Lead WHERE LastName = 'Lead' LIMIT 1];

        // First convert
        Database.LeadConvert lc = new Database.LeadConvert();
        lc.setLeadId(lead.Id);
        lc.setDoNotCreateOpportunity(true);
        lc.setConvertedStatus(getConvertedStatus());
        Database.convertLead(lc);

        // Confirm only one task from the single conversion
        List<Task> tasks = [
            SELECT Id FROM Task
            WHERE Subject = 'Post-Conversion Follow-Up — Schedule Discovery Call'
        ];
        System.assertEquals(1, tasks.size(), 'Only one Task should exist after a single conversion');
    }

    private static String getConvertedStatus() {
        LeadStatus cs = [SELECT MasterLabel FROM LeadStatus WHERE IsConverted = true LIMIT 1];
        return cs.MasterLabel;
    }
}
