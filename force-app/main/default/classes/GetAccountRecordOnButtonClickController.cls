public with sharing class GetAccountRecordOnButtonClickController {
    @AuraEnabled(cacheable = true)
    Public Static List<Account> getAccountDetails() 
    {
       return [SELECT Id, Name FROM Account ORDER BY CreatedDate DESC LIMIT 5];
    }
}