/*
Q.	Two objects exist in the Salesforce org: Event__c and EventRegistration__c. They are related to each other through a lookup relationship, with Event__c being the parent and EventRegistration__c being the child object.Custom Fields on Objects:
		1. **Event__c:**
		  - Name (text)
		  - EventCapacity__c (number)
		  - Status (Open by default, with options for In Progress and Closed)
		 
		2. **EventRegistration__c:**
		  - ApplicantEmail__c (text)
		  - ApplicationName__c (text)
		  - Status (Applied by default, with options for Accepted, Rejected, and Waiting)
		   - eventid (Relationship Field)
		Requirements:
		1. When a new EventRegistration__c record is created and its status is either "Applied" or "Accepted," the EventCapacity__c 
		should be reduced by one.

		2. If the EventCapacity__c becomes 0 as a result, new EventRegistration__c records 
		will be set to "Waiting" status.

*/

public with sharing class EventRegistrationTriggerHandler 
{
    public static void EventCapacityUpdate(list<EventRegistration__c> EList)
    {

        set<Id> EventIdSet = new set<Id>();
        Map<Id,Event__c> EvantMap = new map<Id,Event__c>();
        
            for(EventRegistration__c EvRes : EList)
            {
                EventIdSet.add(EvRes.EventId__c);
            }
        

        for(EventRegistration__c Eres : [select id, name, Status__c, EventId__c,EventId__r.EventCapacity__c from EventRegistration__c where EventId__c in :EventIdSet])
        {
            if(Eres.EventId__r.EventCapacity__c != 0)
                {
                    if(Eres.Status__c == 'Applied' || Eres.Status__c == 'Accepted' )             
                        {
                            Event__c EventObj = new Event__c();
                            EventObj.id = Eres.EventId__c;
                            EventObj.EventCapacity__c = Eres.EventId__r.EventCapacity__c - 1 ;
                            EvantMap.put(EventObj.id,EventObj);
                        }
                }

            else if(Eres.EventId__r.EventCapacity__c == 0)
                {
                    Eres.Status__c = 'waiting';   
                }
            
                update Eres;
        }
        
            update EvantMap.values();

    }
    
}