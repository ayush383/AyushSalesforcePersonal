trigger CaseTrigger on Case (before insert, before Update, After Insert, After Update) 
{

switch on Trigger.OperationType {
    when After_Insert 
    {
        CaseTriggerHandler.FollowUpTastCreationAfterInsert(trigger.new);

        CaseTriggerHandler.UpdateAccountPriorityBasedOnEscalatedcaseCountOnAfterInsert(trigger.new);
    }
    when After_Update 
    {
        CaseTriggerHandler.FollowUpTastCreationAfterUpdate(Trigger.newMap, Trigger.OldMap);
       CaseTriggerHandler.UpdateAccountPriorityBasedOnClosedcaseCountOnAfterUpdate(trigger.newMap, Trigger.OldMap);

        System.debug('after Update');
    }
    when else {
        
    }
}



}