trigger OpportunityLineItemTrigger on OpportunityLineItem (before insert, before update, after insert, after update, before delete, after delete, after undelete) {
    switch on Trigger.operationType {
        when BEFORE_INSERT 
        {
           OpportunityLineItemTriggerHandler.RestrictProductInsertion(trigger.New);
            System.debug('before insert');
            
        }
        when AFTER_INSERT {
          // Question : -  Total number of OpportunityLineItem accociated with account . count it and update number of product fieldon account Object.    
            //OpportunityLineItemTriggerHandler.CountOliToUpdateAccount(trigger.New);
          
        }

        when Before_delete
        {
           

        }
        when else {
            // Handle other operation types if necessary
        }
    }
}