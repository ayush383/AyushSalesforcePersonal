public class ServiceDiaplay {

    public List<Service__c> serviceList{get;set;}
    
    public ServiceDiaplay(ApexPages.StandardController sc){
        serviceList= new list<Service__c>();
        serviceList =[select id,Name,Opportunity__c,hours__c,rate__c,Project_estimation__c,createddate from Service__c order by createddate desc limit 10];
    }
    
    
    
    
    
    
    
}