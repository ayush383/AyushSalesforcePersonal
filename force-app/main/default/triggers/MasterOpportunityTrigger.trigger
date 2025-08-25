trigger MasterOpportunityTrigger on Opportunity (before insert, after insert, before update, after update,
                                                 before delete, after delete) {

    
    
    if (Trigger.isBefore) {
    if (Trigger.isInsert) 
    {
      
    } 
                                                     
    if (Trigger.isUpdate) 
    {
        //  MasterOpportunityHandler.RestrictingOppAmtChange(trigger.newmap,trigger.oldmap);
        // System.debug('this is before update');
    }
    
    if (Trigger.isDelete) {
      // Call class logic here!
    }
  }

  if (Trigger.isAfter) {
    if (Trigger.isInsert) 
    {
       MasterOpportunityHandler.currencyCnvertAPI(trigger.new); 
      System.debug('this is after insert');
      //Use after triggers when you need to perform long-running or asynchronous operations that shouldn't block the user's interaction with the system.
    
      MasterOpportunityHandler.AfterInsertMaxOpportunityCalculator(trigger.new);
    } 
    if (Trigger.isUpdate) 
      {
       MasterOpportunityHandler.AfterUpdateMaxOpportunityCalculator(trigger.newMap, trigger.oldMap);
         // MasterOpportunityHandler.CreationOfFollowUpTask(trigger.newMap, trigger.oldMap);
      }
    if (Trigger.isDelete) 
      {
       MasterOpportunityHandler.AfterDeleteMaxOpportunityCalculator(trigger.old);
      }
       if (Trigger.isunDelete) {
      // Call class logic here!
    }
  }
    
    
    
    
    
    
}