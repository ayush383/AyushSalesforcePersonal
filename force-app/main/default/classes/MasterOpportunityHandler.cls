public class MasterOpportunityHandler 
{

/*_________________________________________________________________________________________________________________________________________________________________________________________________________*/

// Restricting Decresing Opportunity Amount -- Before Update

    public static void RestrictingOppAmtChange(map<id,opportunity> newOpportunityMap , map<id,opportunity> oldOpportunityMap)
        {
            for(opportunity opp : newOpportunityMap.values())
                {
                    if(newOpportunityMap.get(opp.id).amount < oldOpportunityMap.get(opp.id).amount)
                        {
                            opp.addError('Decresing Opportunity Amount is not permited Restricetd by Trigger');
                        }
                }
        }


/*_________________________________________________________________________________________________________________________________________________________________________________________________________*/
       
    public static void currencyCnvertAPI(list<opportunity> newOppList)
    
        {
           
            FutureMethodforCallout(Json.serialize(newOppList));
        }

                                                    //  to to callOut from trigger we have to do it asyncronously 
    @future(callout= true)                            //so we are using @future(callout= true)  --> (callout= true) shows it is a callout method
    public static void FutureMethodforCallout(string JsonCurrenctyList) // future methode only take premitive datatype as argument so we are converting list of opportunity to string and then passing it to future method.
        {
            
            try
                {
                    list<opportunity> newOppList = (list<opportunity>) json.deserialize(JsonCurrenctyList,list<opportunity>.class);
                        System.debug(newOppList);
                    List<Opportunity> OpportunityListToUpdate = new list<Opportunity>();
                            for(opportunity newOpp : newOppList)
                                {
                                    opportunity oppObj = new opportunity(); // new opportunity object is liye bana rahe kiyo ki ye after insert trigger hei .and isme aise hi new object bana ke hi and then value assign kr ke hi update kr sakte hei .
                                    oppObj.id = newOpp.id; 
                                    oppObj.Amount_In_INR__c = CurrencyConverterClass.ConvertCurrencyToINR(newopp.amount);
                                    System.debug('Amount in inr is ' + oppObj.Amount_In_INR__c);
                                    OpportunityListToUpdate.add(oppObj);
                                } 
                                
                                update OpportunityListToUpdate ;
                                

                                    
                }
            catch(Exception e)
                {
                    System.debug(e.getMessage());
                }
        } 
/*_________________________________________________________________________________________________________________________________________________________________________________________________________*/

public static void AfterInsertMaxOpportunityCalculator(list<opportunity> newOpportunityList)
{
    set<ID> AccountIdSet = new set<ID>();
    Map<Id,Account> newAccountMap = new map<ID,Account>();
    Map<Id,Decimal> AccountIdAndMaxOppAmtMAp = new map<id,decimal>();
    id agrAccountid = null;
    decimal AgrMaxAmount = null;
        for(opportunity oppObj : newOpportunityList)
            {
                AccountIdSet.add(oppObj.accountid); 
            } 

            for(AggregateResult agr : [select  max(amount) maxAmt, accountID from opportunity 
                                        where accountID in :AccountIdSet group by accountID])
                {
                    AccountIdAndMaxOppAmtMAp.put((Id)agr.get('accountID'),(decimal)agr.get('maxAmt'));
                    
                }
                
    list <opportunity> oppWithMaxamt = [select  name, accountId, amount from opportunity 
                                                 where Accountid In :AccountIdAndMaxOppAmtMAp.keyset() and amount IN :AccountIdAndMaxOppAmtMAp.values()   order by createdDate desc];
                    
            for(opportunity opp1 : oppWithMaxamt)
                {
                    Account Acc = new Account();
                    Acc.id = opp1.AccountID;
                    Acc.Max_Opportunity__c = ' ';
                    Acc.Max_Opportunity__c = Opp1.Name + Acc.Max_Opportunity__c;
                    newAccountMap.put(Acc.id,Acc);
                }
               
                        update newAccountMap.values();
             

} 

/*_________________________________________________________________________________________________________________________________________________________________________________________________________*/
public static void AfterUpdateMaxOpportunityCalculator(map<id,opportunity> newOpportunityMap , map<id,opportunity> oldOpportunityMap)
    {
        set<Id> AccountIdSet = new set<Id>();
        Map<Id,Account> MapToUpdateAccount = new Map<Id,Account>(); // to do Update after Associating Account with its max amout opportunity name 
        Map<ID,Decimal> AccountIdWithMaxAmount = new Map<Id,Decimal>(); // to use in SOQL Query to query Opportunity
        for(Opportunity OppNew : newOpportunityMap.values())
            {
                if(OppNew.AccountId != Null)
                AccountIdSet.add(OppNew.AccountId);
            }
        for(Opportunity OppOld : oldOpportunityMap.values())
            {
                if(OppOld.AccountId != Null)
                AccountIdSet.add(OppOld.AccountId);
            }
            System.debug(AccountIdSet);
        for(AggregateResult agr : [select Max(Amount) MaxOppAmt, AccountId from Opportunity
                                where AccountId IN :AccountIdSet Group By AccountId])
            {
                
                AccountIdWithMaxAmount.Put((ID)agr.get('AccountId'),(decimal)agr.get('MaxOppAmt'));
                
            }
        List<Opportunity> OpportunityList = [select Id,Amount,Name,AccountID from Opportunity where AccountId In :AccountIdWithMaxAmount.keyset()
                                             AND Amount in :AccountIdWithMaxAmount.values() Order By CreatedDate desc];
           
        for(Opportunity Opp : OpportunityList)
                {
                    Account Acc =  New Account();
                    Acc.Id = opp.AccountId;
                    Acc.Max_Opportunity__c = ' '; // pahele wala value ko null krne ke liye 
                    Acc.Max_Opportunity__c = Opp.Name + Acc.Max_Opportunity__c;
                    MapToUpdateAccount.Put(Acc.Id,Acc);
                    System.debug('Account is ' + Acc.Id + 'Opportunity with max amount is ' + Acc.Max_Opportunity__c );
                }
                
        for(Opportunity OppNew1 : newOpportunityMap.values())
            {
                
                if (newOpportunityMap.get(OppNew1.ID).AccountId != oldOpportunityMap.get(OppNew1.ID).AccountId && newOpportunityMap.get(OppNew1.ID).AccountId != Null)
                    {
                        System.debug('Inside NewAccountUpdate Loop '+ MapToUpdateAccount.values());
                        Update MapToUpdateAccount.values();
                        //AfterInsertMaxOpportunityCalculator(newOpportunityMap.Values());
                    }
            else if(newOpportunityMap.get(OppNew1.ID).AccountId == Null)
                {
                    AfterDeleteMaxOpportunityCalculator(oldOpportunityMap.Values());
                }
            }
        for(Opportunity OppOld1 : oldOpportunityMap.values())
            {
                if(newOpportunityMap.get(OppOld1.ID).AccountId != oldOpportunityMap.get(OppOld1.ID).AccountId && oldOpportunityMap.get(OppOld1.ID).AccountId != Null)
                    {
                       
                        System.debug('Inside OldAccountUpdate Loop '+ MapToUpdateAccount.values());
                        Update MapToUpdateAccount.Values();
                    }
            else if(oldOpportunityMap.get(OppOld1.ID).AccountId == Null)
                {
                    AfterInsertMaxOpportunityCalculator(newOpportunityMap.Values());
                }
            }
    }

/*_________________________________________________________________________________________________________________________________________________________________________________________________________*/
   
/*

more then 100 record insert hua yaa update hua tho ye nahi kaam krega beacuse soql for loop ke andar hei and it will throw 101 exception.
    public static void AfterUpdateMaxOpportunityCalculator(map<id,opportunity> newOpportunityMap , map<id,opportunity> oldOpportunityMap)
        {
        
        
            set<id> AccountIdSet = new set<id>();
            map<id,Account> AccountMap = new map<id,Account>();
            // updating new Account for which updated opportunity is getting related  and adding Opportunity name  to its Max_Opportunity__c field
            for(opportunity oppObj : newOpportunityMap.values())
                {
                    AccountIdSet.add(oppObj.accountID);
                
                    if(newOpportunityMap.get(oppObj.id).accountID != oldOpportunityMap.get(oppObj.id).accountID && newOpportunityMap.get(oppObj.id).accountID != null )
                        {
                            for(AggregateResult agr : [select max(amount) maxAmt , AccountId from opportunity
                                                        where accountID in :AccountIdSet group by AccountId])
                                {
                                    id agrAccountid = (id)agr.get('AccountId');
                                    decimal AgrMaxAmount = (decimal)agr.get('maxAmt');
                                    list<opportunity> oppWithMaxamt = [select name, amount, accountid from opportunity
                                                                       where accountID  = :agrAccountid and amount = :AgrMaxAmount order by createdDate desc];
                                    Account acc = new Account();
                                    Acc.id  = agrAccountid;
                                    Acc.Max_Opportunity__c = '';
                                        for(opportunity opp1 : oppWithMaxamt )
                                            {
                                               acc.Max_Opportunity__c = opp1.name + ',' + acc.Max_Opportunity__c;
                                            }
                                    
                                            AccountMap.put(Acc.id,acc);
                                }
                        }  

                } 

// updating Old Account for which updated opportunity is getting deleted   and deleting  Opportunity name  from its Max_Opportunity__c field
    
            for(opportunity oppObj2 : OldOpportunityMap.values())
            {
                AccountIdSet.add(oppObj2.accountID);

                if(oldOpportunityMap.get(oppObj2.id).accountID != null )
                    {
                        for(AggregateResult agr : [select max(amount) maxAmt , AccountId from opportunity
                                                    where accountID in :AccountIdSet group by AccountId])
                            {
                                id agrAccountid = (id)agr.get('AccountId');
                                decimal AgrMaxAmount = (decimal)agr.get('maxAmt');
                                list<opportunity> oppWithMaxamt = [select name, amount, accountid from opportunity
                                                                where accountID  = :agrAccountid and amount = :AgrMaxAmount order by createdDate desc];
                                Account acc = new Account();
                                Acc.id  = agrAccountid;
                                Acc.Max_Opportunity__c = '';
                                    for(opportunity opp1 : oppWithMaxamt )
                                        {
                                        acc.Max_Opportunity__c = opp1.name + ',' + acc.Max_Opportunity__c;
                                        }
                                
                                        AccountMap.put(Acc.id,acc);
                            }
                    }  

                }               update AccountMap.values();
           
        }
*/
/*_________________________________________________________________________________________________________________________________________________________________________________________________________*/

    public static void AfterDeleteMaxOpportunityCalculator(list<opportunity> OldOpportunityList)
        {
            set<ID> AccountIdSet = new set<ID>();
            Map<Id,Account> newAccountMap = new map<ID,Account>();
            Map<Id,Decimal> AccountIdAndMaxOppAmtMAp = new map<id,decimal>();

                for(opportunity oppObj : OldOpportunityList)
                    {
                        AccountIdSet.add(oppObj.accountid); 
                    } 
        
                    for(AggregateResult agr : [select  max(amount) maxAmt, accountID from opportunity 
                                                where accountID in :AccountIdSet group by accountID])
                        {
                            AccountIdAndMaxOppAmtMAp.put((Id)agr.get('accountID'),(decimal)agr.get('maxAmt'));
                            
                        }
                        
            list <opportunity> oppWithMaxamt = [select  name, accountId, amount from opportunity 
                                                         where Accountid In :AccountIdAndMaxOppAmtMAp.keyset() and amount IN :AccountIdAndMaxOppAmtMAp.values()   order by createdDate desc];
                            
                    for(opportunity opp1 : oppWithMaxamt)
                        {
                            Account Acc = new Account();
                            Acc.id = opp1.AccountID;
                            Acc.Max_Opportunity__c = ' ';
                            Acc.Max_Opportunity__c = Opp1.Name + Acc.Max_Opportunity__c;
                            newAccountMap.put(Acc.id,Acc);
                        }
                       
                                update newAccountMap.values();
                     

        } 

/*_________________________________________________________________________________________________________________________________________________________________________________________________________*/

// Question: - creation of follow-up tasks for sales representatives whenever an opportunity’s stage changes in the Salesforce org.


    Public Static Void CreationOfFollowUpTask(map<Id,Opportunity> newOpportunityList , map<Id,Opportunity> oldOpportunityList )
        {
           
            list<Task> TaskListToInsert = new list<Task>(); 

            for(Opportunity Opp : newOpportunityList.values())
                {
                    if(newOpportunityList.get(Opp.id).StageName != oldOpportunityList.get(Opp.id).StageName)
                        {
                            Task FollowUpTask = new Task();
                            FollowUpTask.WhatId = opp.id;
                            FollowUpTask.OwnerId = '00G5g000001BAhXEAW';
                            FollowUpTask.Subject = 'Opportunity Stage Name Updated send letter ';
                            FollowUpTask.Status =  'In Progress';
                            FollowUpTask.Priority = 'Normal';
                            
                            TaskListToInsert.add(FollowUpTask);
                        }
                } 
                Insert TaskListToInsert; //  using Insert because we are creating new task not updating old . update krne ki liye we need to put task id. 

        }






























/*_________________________________________________________________________________________________________________________________________________________________________________________________________*/

}// end of class