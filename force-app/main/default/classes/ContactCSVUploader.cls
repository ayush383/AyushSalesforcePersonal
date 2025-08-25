public with sharing class ContactCSVUploader {
    @AuraEnabled
    public static void insertContacts(List<Map<String, String>> contactList) {
        List<Contact> contactsToInsert = new List<Contact>();

        for (Map<String, String> record : contactList) {
            Contact c = new Contact();
            if (record.containsKey('FirstName')) c.FirstName = record.get('FirstName');
            if (record.containsKey('LastName'))  c.LastName = record.get('LastName');
            if (record.containsKey('Email'))     c.Email = record.get('Email');
            if (record.containsKey('Phone'))     c.Phone = record.get('Phone');
            if (record.containsKey('AccountId')) c.AccountId = record.get('AccountId');
            contactsToInsert.add(c);
        }

        if (!contactsToInsert.isEmpty()) {
            insert contactsToInsert;
        }
    }
}
