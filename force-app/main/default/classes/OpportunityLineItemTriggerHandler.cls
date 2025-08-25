public with sharing class OpportunityLineItemTriggerHandler 
{

// Question : -  Total number of OpportunityLineItem accociated with account . count it and update number of product field on account Object.    
    Public static void CountOliToUpdateAccount(list <opportunityLineItem> NewOpportunityLineItemList)
        {
            set<Id> AccountIdSet = new Set<ID>();
            map<Id,Account> AccountMapTOUpdate = new map<ID,Account>();

            for(opportunityLineItem opli: NewOpportunityLineItemList)   
                {
                    opportunity opp = [Select id, AccountId from opportunity where id = :opli.OpportunityId ];
                    AccountIdSet.add(opp.AccountId);
                }
               
            for(AggregateResult agr : [Select Count(ID) OpliCount, Opportunity.AccountId AliasOfAccID  from opportunityLineItem
                                        where Opportunity.AccountId in :AccountIdSet Group by Opportunity.AccountId])
                {
                    Account acc = new Account();
                    acc.id = (id)agr.get('AliasOfAccID');
                    acc.Number_of_Products__c = (Integer)agr.get('OpliCount');
                    AccountMapTOUpdate.put(acc.id,acc);

                }   Update AccountMapTOUpdate.values();
        } // end of CountOliToUpdateAccount method
 
/*_________________________________________________________________________________________________________________________________________________________________________________________________________*/
                
// Question :-Prevent user to add more then 5 opportunity products under opportunity.  before Insert

Public static void RestrictProductInsertion(list<opportunityLineItem> NewOpportunityLineItemList)
{
    list<id> OpportunityIdSet = new list<Id>();
    map<id,integer> OpportunityIdWithProductCountMap = new map<id,integer>();
    integer existingcount = 0;
    integer newCount = 0;
    
    for(opportunityLineItem opli : NewOpportunityLineItemList)
        {
            if(opli.OpportunityId != null)
                {
                    OpportunityIdSet.add(opli.OpportunityId); 
                }
        
        }
    for(AggregateResult agr : [select count(id) OpliCount , OpportunityId from opportunityLineItem
                                        where OpportunityId in :OpportunityIdSet group by OpportunityId])
        {
            OpportunityIdWithProductCountMap.put((id)agr.get('OpportunityId'),(integer)agr.get('OpliCount'));
            
        }
//      Iterate through the Trigger.new records and validate the count
        for(opportunityLineItem opli : NewOpportunityLineItemList)
        {
           if(OpportunityIdWithProductCountMap.containskey(opli.OpportunityId))
            {
                existingcount = OpportunityIdWithProductCountMap.get(opli.OpportunityId);
                newCount = existingcount + 1 ; // +1 for the current record being inserted

//              Check if the new count exceeds 5
                if(newCount > 5)
                    {
                        opli.addError('there are already 5 product present ');
                    }
                else
                    {  // Update the map with the new count
                        OpportunityIdWithProductCountMap.put(opli.OpportunityId,newCount);
                    }
            }



        }
    
}




/*_________________________________________________________________________________________________________________________________________________________________________________________________________*/
 
/*_________________________________________________________________________________________________________________________________________________________________________________________________________*/
 
/*_________________________________________________________________________________________________________________________________________________________________________________________________________*/
 




} //  end of class