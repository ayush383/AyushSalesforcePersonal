public  class ImperativeMethodFaculityController {

    @AuraEnabled(cacheable=true)    
    
    public static list<faculty__c> getFaculityDetails() {
        return[select id, name from faculty__c order by createddate desc limit 5];
        
    }
}