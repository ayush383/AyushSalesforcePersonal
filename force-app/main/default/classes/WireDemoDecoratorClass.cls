public with sharing class WireDemoDecoratorClass {
   
    @AuraEnabled(cacheable=true)       //Apex, methods marked with @AuraEnabled need to be static
    public static List<Student__c> getStudentList() {
        return [select id,name,rollno__c,email__c from student__c order by createddate desc limit 5];
//          or 
// List<student__c> sLIst  = [select id,name from student__c order by createddate desc limit 5];
//   return slist;

    }
}


/* marking @AuraEnabled methods as static ensures that they can be accessed safely and efficiently
 from Lightning components, given the stateless and asynchronous nature of the client-server interaction
  in Salesforce Lightning.*/