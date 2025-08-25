trigger EventRegistrationTrigger on EventRegistration__c (before insert, after insert) 

{
    if(trigger.isbefore)
    {

    }

    if (trigger.isinsert)
    {
        EventRegistrationTriggerHandler.EventCapacityUpdate(trigger.new);
    }






}