public class AccountActionHandler {

/* ________________________________________________________________________________________________________________________________________________________________________________________ */

     //when a account is created it should also create a contact of account name(acct name  = cont.lastname)
     //git updated  to check update in github but not deployed to dev org.
    public static void createContact(list<Account> accountList){
        
        list<contact> contactlist= new list<contact>();
    
    for(Account actobj:accountList){
        
        contact contobj = new contact();// creating object of contact
        
        contobj.AccountId = actobj.Id; // for relating the account and contact
        contobj.LastName = actobj.Name; //assigning account name to last name of contact 
        contobj.Description = 'this contact is automatically created as acc was created  using trigger AccountActions.createContact method';
        contactlist.add(contobj);//adding this contact instance to the contact list
      
    }
       
    
    if(!contactlist.isEmpty())  //isEmpty(): This is a method provided by the List class in Apex. It checks if the list is empty,
    {                            // contactlist.isEmpty() returns true (indicating the list is empty),
        
        insert contactlist; // in salesforce as standard practise we should not write dml statement within the for loop
        
    }
        
    }

    
 /* ________________________________________________________________________________________________________________________________________________________________________________________ */
   
    //whenever  Account rating is changed from Hot/cold to Warm then opportunity is created. opportunity will be created only when rating will be changed to warm
    
    public static void createOpportunities(Map<Id,Account> newAccountMap,Map<Id,Account> oldAccountMap) // passing parameter map of id,account
    {
        list<Opportunity> opportunityList = new list<Opportunity>();
        
        //looping throungh newMap
        
        for(Account acctObj:newAccountMap.values()) // value method automatically give list of Account because in key value pair we have account in value place

        {
            //checking wheather account rating is changed or not.
            if(newAccountMap.get(acctObj.Id).Rating != oldAccountMap.get(acctObj.Id).Rating ) // comparing  old value of rating with new value of rating in same record.
                if(newAccountMap.get(acctObj.Id).Rating == 'Warm')// comparing new value of rating is warm or not.
            {
                
                // as newAccountMap.get(actObj.Id).Rating contains new value of rating record and oldAccountMap.get(actObj.Id).Rating contains old value of rating record
            {
                
             Opportunity  OpportunityObj = new  Opportunity(); //creating opportunity object
               OpportunityObj.AccountId = acctObj.Id; 
                OpportunityObj.Name = acctObj.Name;
                OpportunityObj.StageName = 'Prospecting';  // it  is required field so we are giving manually only so that it could get saved
                OpportunityObj.CloseDate = system.today(); //it  is required field so we are giving manually only so that it could get saved
                OpportunityObj.Description ='this opportunity is automatically created as acc stagename was updated  using trigger AccountActions.createOpportunities method';
               opportunityList.add (OpportunityObj);   //adding this opportunity instance to the opportunity list         }
            
            }            
        }
        
        if(!opportunityList.isEmpty()){
            insert opportunityList; // in salesforce as standard practise we should not write dml statement within the for loop
        }
        
    }
}

/* ________________________________________________________________________________________________________________________________________________________________________________________ */
// Method to Prevent Account deletion if there is opportunity associated with it . Trigger event (before delete)

        public static void DoNotDeleteAccount(map<ID,Account> OldAccountMap)
            {
                set<id> AccountWithOppIdSet = new set<id>();

                for(Account acc : [select id from Account where id in (select accountID from opportunity)])
                    {
                        AccountWithOppIdSet.add(acc.id);
                    }
                for(Account Acc1 : OldAccountMap.values())
                    {
                        if(AccountWithOppIdSet.contains(Acc1.id))
                        {
                            Acc1.addError('This Account cannot be deleted as it is associated with an Opportunitiy');
                        }
                    }
            }





/* ________________________________________________________________________________________________________________________________________________________________________________________ */

// Method to Prevent Account deletion if there is primary contact associated with it . Trigger event (before delete)



    public static void PreventAccDelContactPresent(List<Account> oldAccounts) 
    {

        Set<Id> accountIdsWithPrimaryContact = new Set<Id>();

        // Query for accounts with primary contacts
        for (Contact contact : [SELECT AccountId FROM Contact WHERE IsPrimary__c = true AND AccountId IN :oldAccounts]) {
            accountIdsWithPrimaryContact.add(contact.AccountId);
            // we are quering contact because it is mostly prevented to write sub query in apex (parent -->child ) although we can write but generally we shoud avoid .

        }

        // Check if any of the accounts being deleted have primary contacts
        for (Account acc : oldAccounts) 
        // agar delete krne se rokn hei tabhi(before Delete)
        {
            if (accountIdsWithPrimaryContact.contains(acc.Id)) {
                acc.addError('Cannot delete account because it has a primary contact associated with it.');
            }
        }
    


        
    }

    // this can be implemented with query [select id from account where id in (select Accountid from contact where IsPrimary__c = true )]
    // also we can use trigger.oldmap to implement this as we did in DoNotDeleteAccount method 

/* ________________________________________________________________________________________________________________________________________________________________________________________ */

// Question -  if custom field Close_all_Opps__c is marked true(update) then its all associated opportunities should have stageName field as closed won.
    
/* _______________________________ Bulkified Trigger ________________________________________________________ */

    Public static void CloseAllOpportunityusingCheckbox(map<Id,Account> newAccountMap, map<Id,Account> oldAccountMap)
        {
            List<Opportunity> oppList = new List<Opportunity>();
          //  Map<Id,List<Opportunity>> AccountIDOppListMap = new Map<Id,List<Opportunity>>();
            
        list<Account> AccountList = [select id,(select id,stageName from Opportunities) from account where id IN :newAccountMap.Values() ]; 
            
           for(account acc3 :AccountList)
                {
                    //AccountIDOppListMap.put(acc3.id,acc3.Opportunities);
                    list<Opportunity> oppListFromMap  = acc3.Opportunities; // yaha pe is liye initialise kre kiyo ki agar suru me hi ye list bana de tho bus last value ka opportunities update kr raha tha .
                    for(Opportunity oppobj : OppListFromMap)
                        {
                            oppObj.StageName = 'Closed Won';
                            oppObj.CloseDate = system.today();
                            System.debug('opp stage name updated ');
                            oppList.add(oppObj); // alag list me dale taki dml exception naa hojaye 15o dml se jaida 
                        }

                }
           
            for(Account Acc : newAccountMap.values())
                {
                    /* aise v kr sakte map ka use kr ke 

                            list<Opportunity> oppListFromMap  = AccountIDOppListMap.get(acc.id); // yaha pe is liye initialise kre kiyo ki agar suru me hi ye list bana de tho bus last value ka opportunities update kr raha tha .
                                for(Opportunity oppobj : OppListFromMap)
                                    {
                                        oppObj.StageName = 'Closed Won';
                                        oppObj.CloseDate = system.today();
                                        System.debug('opp stage name updated ');
                                        oppList.add(oppObj); // alag list me dale taki dml exception naa hojaye 15o dml se jaida 
                                    }
                    */           
                        

        if(newAccountMap.get(Acc.id).Close_all_Opps_c__c != oldAccountMap.get(Acc.id).Close_all_Opps_c__c && newAccountMap.get(Acc.id).Close_all_Opps_c__c == true)
            {
                if (!oppList.isEmpty()) 
                    {
                        update oppList;
                    }
            }


        }
                            
        }

/* ________________________________________________________________________________________________________________________________________________________________________________________ */
/*
// Question -  if custom field Close_all_Opps__c is marked true then its all associated opportunities shold have stageName field as closed won.
Public static void CloseAllOpportunityusingCheckbox(map<Id,Account> newAccountMap, map<Id,Account> oldAccountMap )
{
    list<Opportunity> UpdatedOppList = new List<Opportunity>();

        for(Account Acc : newAccountMap.values())
        {
            if(newAccountMap.get(acc.id).Close_all_Opps_c__c != oldAccountMap.get(acc.id).Close_all_Opps_c__c && newAccountMap.get(acc.id).Close_all_Opps_c__c == true)
                { 
                for(opportunity opp : [select id, AccountId, StageName from opportunity
                                            where accountID = :acc.id ])
                        {
                            Opportunity oppObj = new Opportunity();
                            oppObj.id = opp.id;
                            oppObj.StageName = 'Closed Won';
                            oppObj.CloseDate = system.today();
                            UpdatedOppList.add(oppObj);

                        }
                    }
                    } update UpdatedOppList;

}


*/


/* ________________________________________________________________________________________________________________________________________________________________________________________ */
/*
Question - Write a trigger on the Account when the Account is updated 
            check all opportunities related to the account. 
            Update all Opportunities Stage to close lost if an 
            opportunity created date is greater than 30 days from today and stage not equal to close won.
*/

    Public static void UpdateOpportunityOnAccountUpdate(Map<Id,Account> AccNewMap, Map<Id,Account> AccOldMap)
        {
           
            list<opportunity> OpportunityListToUpdate = new List<Opportunity>();
            
                for(Account acc :  [select id, (Select id, StageName, CloseDate, CreatedDate from Opportunities) 
                                        from account where id in :AccNewMap.Values()])
                                                               // AccNewMap.Keyset()  ye v chalega 
                {
                    if(acc.Opportunities!= null )
                    {
                        List<Opportunity> OpportunityList = acc.Opportunities;
                            for(Opportunity opp : OpportunityList)
                                {
                                    if(opp.CreatedDate < system.today() - 30 && opp.StageName != 'closed won')
                                        {
                                            opportunity opp2 = new Opportunity();
                                            opp2.Id = opp.id;
                                            opp2.StageName = 'closed Lost';
                                            OpportunityListToUpdate.add(opp2);
                                            
                                        }
                                        
                                    
                                }
                    }

                }   
                update OpportunityListToUpdate;
        }

/* ________________________________________________________________________________________________________________________________________________________________________________________ */










}