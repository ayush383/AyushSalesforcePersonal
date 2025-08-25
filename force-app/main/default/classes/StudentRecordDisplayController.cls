public with sharing class StudentRecordDisplayController {
    public list<Student__c> studentList{get;set;}
    Public List<Account> accList {get; set; }
    public StudentRecordDisplayController(ApexPages.StandardController sc) 
    {
        studentList = [select name, course_opted__c, rollno__c, Age__c, email__c,  phone_no__c  from  Student__c order by createddate desc limit 5];
        accList = [select name , numberofEmployees,type,rating from account order by createddate desc limit 5];
    }


   
 
}