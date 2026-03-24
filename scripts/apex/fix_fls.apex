// Fix FLS: Grant System Admin profile read+edit on all DOOM Inc custom Lead fields
// Approach: query existing FieldPermissions records and update, or insert if missing

Profile p = [SELECT Id FROM Profile WHERE Name = 'System Administrator' LIMIT 1];

List<String> fields = new List<String>{
    'Lead.GTM_Segment__c',
    'Lead.ICP_Fit__c',
    'Lead.Last_Touched_By__c',
    'Lead.Lead_Score__c',
    'Lead.Outbound_Sequence__c',
    'Lead.Persona__c',
    'Lead.SLA_Tier__c'
};

// Check which FieldPermissions records already exist
Map<String, FieldPermissions> existing = new Map<String, FieldPermissions>();
for (FieldPermissions fp : [
    SELECT Id, Field, PermissionsRead, PermissionsEdit
    FROM FieldPermissions
    WHERE ParentId = :p.Id
    AND SObjectType = 'Lead'
    AND Field IN :fields
]) {
    existing.put(fp.Field, fp);
}

List<FieldPermissions> toInsert = new List<FieldPermissions>();
List<FieldPermissions> toUpdate = new List<FieldPermissions>();

for (String f : fields) {
    if (existing.containsKey(f)) {
        FieldPermissions fp = existing.get(f);
        fp.PermissionsRead = true;
        fp.PermissionsEdit = true;
        toUpdate.add(fp);
    } else {
        toInsert.add(new FieldPermissions(
            ParentId = p.Id,
            SObjectType = 'Lead',
            Field = f,
            PermissionsRead = true,
            PermissionsEdit = true
        ));
    }
}

if (!toInsert.isEmpty()) insert toInsert;
if (!toUpdate.isEmpty()) update toUpdate;

System.debug('Inserted: ' + toInsert.size() + ' | Updated: ' + toUpdate.size());
