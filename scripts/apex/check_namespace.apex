// Check org namespace and verify field accessibility
Organization org = [SELECT NamespacePrefix FROM Organization LIMIT 1];
System.debug('Namespace: ' + org.NamespacePrefix);

// Also verify field API names via describe
Map<String, Schema.SObjectField> fields = Schema.SObjectType.Lead.fields.getMap();
List<String> customFields = new List<String>();
for (String f : fields.keySet()) {
    if (f.endsWith('__c')) customFields.add(f);
}
customFields.sort();
System.debug('Custom fields on Lead: ' + customFields);
