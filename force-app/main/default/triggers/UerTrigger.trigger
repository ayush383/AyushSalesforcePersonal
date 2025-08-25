trigger UerTrigger on User (before insert, after insert, before update, after update) 
{

switch on Trigger.operationType 
{
    when after_update 
    {
        // for (User user : Trigger.new) {
        //     User oldUser = Trigger.oldMap.get(user.Id);
        //     // Check if any relevant fields that you care about are changed
        //     if (user.ManagerId != oldUser.ManagerId || user.Username != oldUser.Username  /* other fields */) {
        //         UserTriggerHandler.handleUserUpdate(user);
        //     }
        // }

        UserTriggerHandler.CountAccountForUser(trigger.new, trigger.oldMap);
        System.debug('method was called sucessfully ');
    }
    when else 
    {
        
    }
}

}