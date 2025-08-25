public with sharing class CaseTriggerHandler     
{
   Public Static Void FollowUpTastCreationAfterInsert(list<Case> NewCaseList)    // contact(one) --> case(many)
   {                                                                            // contact(one) --> task(many)
    // This method creates a follow-up task for each case that is escalated(priority high) and has a primary contact.
    // The task is assigned to a specific user and has a subject indicating the reason
    // for the task creation. The task is created only if the case's priority is 'high' and the contact is marked as primary.

    Set<Id> ContactIdSet = new Set<ID>();
    List<Task> TaskListToInsert = new List<Task>();

  

   for(Case CaseObj : NewCaseList)
    {
        ContactIdSet.add(CaseObj.ContactId);
    }

    for(Case CaseObj2 : [select id, IsEscalated, ContactId, Priority, Contact.IsPrimary__c from case where ContactId In :ContactIdSet])
        {
            if( CaseObj2.Priority == 'high' && CaseObj2.Contact.IsPrimary__c == true)
                {
                    Task FollowUpTask = new Task();
                            FollowUpTask.WhoId = CaseObj2.ContactId;
                            FollowUpTask.OwnerId = '00G5g000001BAhXEAW';
                            FollowUpTask.Subject = 'new Task As Associated Case isEscalated and this is primary contact ';
                            FollowUpTask.Status =  'In Progress';
                            FollowUpTask.Priority = 'high';
                            
                            TaskListToInsert.add(FollowUpTask);


                }
                Insert TaskListToInsert;
        }

    } // End of FollowUpTastCreationAfterInsert

Public Static Void FollowUpTastCreationAfterUpdate(Map<Id,Case> NewCaseMAp, Map<ID,Case> OldCaseMap)
    {
        Set<Id> ContactIdSet = new Set<ID>();
        List<Task> TaskListToInsert = new List<Task>();

        for(Case CaseObj : NewCaseMAp.Values())
        {
            ContactIdSet.add(CaseObj.ContactId);
        }
        for(Case CaseObj1 : OldCaseMAp.Values())
        {
            ContactIdSet.add(CaseObj1.ContactId);
        }

        for(Case CaseObj2 : [select id, IsEscalated, ContactId, Priority, Contact.IsPrimary__c from case where ContactId In :ContactIdSet])
        {
            System.debug('in for loop ');
            if( CaseObj2.Priority == 'high' && CaseObj2.Contact.IsPrimary__c == true)
                {
                    Task FollowUpTask = new Task();
                            FollowUpTask.WhoId = CaseObj2.ContactId;
                            FollowUpTask.OwnerId = '00G5g000001BAhXEAW';
                            FollowUpTask.Subject = 'new Task As Associated Case isEscalated and this is primary contact ';
                            FollowUpTask.Status =  'In Progress';
                            FollowUpTask.Priority = 'high';
                            
                            TaskListToInsert.add(FollowUpTask);
                    System.debug('Task Created id is '+ FollowUpTask.WhoId );

                }
                Insert TaskListToInsert;
        }


    } // End of FollowUpTastCreationAfterUpdate




/* ________________________________________________________________________________________________________________________________________________________________________________________ */

/*
Question - Automate the assignment of an “Account Rating” to Accounts based on the 
            number of Escalated Cases (jiska status = 'Escalated') associated with each Account.
            EscalatedCaseCount > 5 then Account Rating = Hot , EscalatedCaseCount > 3 then Account Rating = Warm, else cold
*/
/* ___________________________________After Insert_____________________________________________________________________________________________________________________________________________________ */

    Public static void UpdateAccountPriorityBasedOnEscalatedcaseCountOnAfterInsert(List<Case> NewCaseList) 
    {
        Set<Id> AccountIdSet = new Set<Id>();                                           // Account(one) --> case(many)
        Map<Id, Integer> AccountIdToEscalatedCaseCountMap = new Map<Id, Integer>();
        List<Account> AccountListToUpdate = new List<Account>();

        for(case CaseObj : NewCaseList)
        {
            AccountIdSet.add(CaseObj.AccountId);
        }

        for(AggregateResult AggResult : [select AccountId, count(Id) ClosedCaseCount from Case 
                                        where AccountId In :AccountIdSet and Status = 'Escalated'  group by AccountId])
        {

            AccountIdToEscalatedCaseCountMap.put((Id)AggResult.get('AccountId'), (Integer)AggResult.get('ClosedCaseCount'));
        
        }

        for(Case CaseObj : NewCaseList)
        {
            Account Acc1 = new Account();
            Acc1.id = CaseObj.AccountId;
               
            if(AccountIdToEscalatedCaseCountMap.get(CaseObj.AccountId) > 5)
            {
                Acc1.Rating = 'Hot';
                AccountListToUpdate.add(Acc1);
            }
            else if(AccountIdToEscalatedCaseCountMap.get(CaseObj.AccountId) > 3)
            {
                Acc1.Rating = 'Warm';
                AccountListToUpdate.add(Acc1);
            }
            else
            {
                Acc1.Rating = 'Cold';
                AccountListToUpdate.add(Acc1);
            }

        }

        Update  AccountListToUpdate;
    } //  End of UpdateAccountPriorityBasedOnClosedcaseCountOnAfterInsert

/*__________________________________________________________After Update______________________________________________________________________________________________________________________________________________*/


    Public static void UpdateAccountPriorityBasedOnEscalatedcaseCountOnAfterUpdate(Map<Id,Case> NewCaseMap, Map<ID,Case> OldCaseMap)
    {
    
        Set<Id> AccountIdSet = new Set<Id>();
        Map<Id, Integer> AccountIdToEscalatedCaseCountMap = new Map<Id, Integer>();
        List<Account> AccountListToUpdate = new List<Account>();

        for(case CaseObj : NewCaseMap.Values())
        {
            AccountIdSet.add(CaseObj.AccountId);

        }
        for(case CaseObj : OldCaseMap.Values())
        {
            AccountIdSet.add(CaseObj.AccountId);
        }

        for(AggregateResult AggResult : [select AccountId, count(Id) ClosedCaseCount from Case 
                                        where AccountId In :AccountIdSet and Status = 'Escalated'  group by AccountId])
        {
            AccountIdToEscalatedCaseCountMap.put((Id)AggResult.get('AccountId'), (Integer)AggResult.get('ClosedCaseCount'));
        }

        for(Case case1 : NewCaseMap.Values())
            {
                if(NewCaseMap.get(Case1.id).Status != OldCaseMap.get(Case1.id).Status)
                    {
                        Account Acc1 = new Account();
                        Acc1.id = Case1.AccountId;

                        if(AccountIdToEscalatedCaseCountMap.get(Case1.AccountId) > 5)
                        {
                            Acc1.Rating = 'Hot';
                            AccountListToUpdate.add(Acc1);
                        }
                        else if(AccountIdToEscalatedCaseCountMap.get(Case1.AccountId) > 3)
                        {
                            Acc1.Rating = 'Warm';
                            AccountListToUpdate.add(Acc1);
                        }
                        else
                        {
                            Acc1.Rating = 'Cold';
                            AccountListToUpdate.add(Acc1);
                        }

                    }
            }
                    Update  AccountListToUpdate;
        }
            
    

/* ________________________________________________________________________________________________________________________________________________________________________________________ */
















/* ________________________________________________________________________________________________________________________________________________________________________________________ */




} // End of Class