trigger AccountActions on Account (before insert, after insert, before update, after update,
                                                 before delete, after delete) 
{

  if (Trigger.isBefore) 
  {
    if (Trigger.isInsert) 
      {
        // Call class logic here!
      } 
    if (Trigger.isUpdate) 
      {
        // Call class logic here!
      }
    if (Trigger.isDelete)
      {
        // Can't delete account if Opportunity is relatd to it. 
      // AccountActionHandler.DoNotDeleteAccount(trigger.old,Trigger.oldMap);
      // AccountActionHandler.DoNotDeleteAccount(trigger.oldMap);
      }
  }

  if (Trigger.isAfter) 
  {
    // after insert
    if (Trigger.isInsert) 
      {
        //when a account is created it should also create a contact of account name(acct name  = cont.lastname)
           
      //  AccountActionHandler.createContact(trigger.new); // calling createContact from accountAction handler class and also passing the parameter trigger.new.it will send list of account that we are going to insert 
      
        //or 
          
              // calling queueable class ContactCreationQueueable which will create contact on creaton of account  
              // system.enqueuejob(new ContactCreationQueueable(trigger.new)); 
      } 
      
      // after update 
    if (Trigger.isUpdate) 
      {
        //whenever  Account rating is changed from Hot/cold to Warm then opportunity is created

           // AccountActionHandler.createOpportunities(trigger.newMap,trigger.oldMap);
            // generally when we have to compare value of old and new then we use trigger.newMap and trigger.oldMap
           // AccountActionHandler.CloseAllOpportunityusingCheckbox(trigger.NewMap,trigger.oldMap);
      
      // Question -Write a trigger on the Account when the Account is updated check all opportunities related to the account. Update all Opportunities Stage to close lost if an opportunity created date is greater than 30 days from today and stage not equal to close won.
            AccountActionHandler.UpdateOpportunityOnAccountUpdate(trigger.newMap, trigger.oldMap);
              System.debug('in after update');
          }
      
if (Trigger.isDelete) 
  {
        // Call class logic here!
  }

  if (Trigger.isUnDelete) 
  {
        // Call class logic here!
  }


  }
    
    
    
    
    
    
}