trigger OpportunityContactTrigger on OpportunityContactRole (before insert, before update) 
{
    switch on Trigger.operationType {
        when  Before_Insert
        {
            OpportunityContactTriggerHandler.RestrictingOppConRoleInsertForClosedOppBeforeInsert(trigger.new);
        }
        when  Before_Update
        {
            
        }
        when else 
        {

        }
    }

}