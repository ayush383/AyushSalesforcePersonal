public with sharing class ContactTriggerHandler 
{
 
// Question  : whenever a new contact is inserted and 
//if it is associated with account then value of count should increse in count contact field(custom field on account).
/*_________________________________________________________________________________________________________________________________________________________________________________________________________*/
 
    public static void AfterInsertCountContactMethod (List<contact> ContactNewList)
        {
            
        // prepare a set of <Id> jisme sara AccountId rahega.
            set<Id> AccountIdSet = new set<Id>();
            Map<Id,Account> AccountMap = new map<id,Account>();
            //now iterate through ContactNewList and get AccountId of each contact and add that to AccountIdSet

                for(contact conObj : ContactNewList)
                    {
                        System.debug('new contact list is ' + conObj);
                        if(conObj.AccountId !=null)
                            {
                                AccountIdSet.add(conObj.AccountId);
                            }
                        
                    }    
                    
                   //AccountIdSet =  {0015g000004CmmQAAS, 0015g0000057JhmAAE, 0015g0000057JhnAAE, 0015g0000057JhoAAE}
            
                   // now we will use for loop with aggregateResult to get number of contact count(id) and AccountId associated with it.
                   list <aggregateResult> agrResultList  = [select count(id) ContCount, AccountId from contact  where AccountId in :AccountIdSet Group by AccountId];
                        // above query return list <aggregateResult>  .  aggregateResult is a return type.   ek single object jaisa hota hei aggregateResult.
                        //AggregateResult:{AccountId=0015g000004CmmQAAS, ContCount=1}, AggregateResult:{AccountId=0015g0000057JhmAAE, ContCount=2}, AggregateResult:{AccountId=0015g0000057JhnAAE, ContCount=1}, AggregateResult:{AccountId=0015g0000057JhoAAE, ContCount=1}
                        //                 _______ek AggregateResult object _________
                        for(aggregateResult agrResult : agrResultList) //  iterating throungh list<aggregateResult>
                        {
                            //Preparing a account to update and assigning it's id value same as AccountId 
                            //of Contact queried in above aggregateResult and also updating its Contact_Count__c  custom field with contact count.
                            Account AccObj = new Account();
                            AccObj.id = (id)agrResult.get('AccountId'); // typecasting and geting  value from object.
                            AccObj.Contact_Count__c = (integer)agrResult.get('ContCount'); // aggregateResul is a single object.
                                                                                            //ContCount is alias and is used in aggregateResult only like in count(id)CountCount
                                                                                            
                            // putting  <id,account> value in AccountMap 
                            // AccountMap is liye liye hei kiyoki isme id ke crosponding accound map krne me easy hota and accurate hota .
                            AccountMap.put(AccObj.id,AccObj);  // map<Id,account>
                        }
                        //update all Account list
                        Update AccountMap.values(); // map.values()gives list of all the values of map <key,values>


        }// End_AfterInsertCountContactMethod 

/*_________________________________________________________________________________________________________________________________________________________________________________________________________*/
 /*
    public static void AfterUpdateCountContactMethod(  map<Id,contact> ContactNewMap, map<Id,contact> ContactOldMap)
        {
           
        set<id> accIdSet  = new set<id>();     // Account  id ka set banaye
        map<id,account> accountMap = new Map<id,Account>();   // AccountMap banaye taki last me id and account ko update kr sake with updated value of Contact count 

       // Iterating throungh New Map of contacts and incresing  Account's Countact count value in new Account jisme ye contact add hua hei .
            for(Contact con : ContactNewMap.values())     // Iterating list of ContactNewMap value  --> ContactNewMap.values() return list of value of map.
                {
                    accIdSet.add(con.accountid);     //  adding account id of  particular contact iterating in this for loop to accIdSet.  
                                                    // con wale for loop ko close is liye nahi kr rahe kiyoki con variable ka use kr rahe to get accoountid.
                    if(ContactNewMap.get(con.id).accountid != ContactOldMap.get(con.Id).accountid && ContactNewMap.get(con.id).accountid != null)
                        {        // jab v do value ko compare krna hei tho map use krna padega to get exact value.--> ContactNewMap.get(con.id).accountid
                                // checking if countact Account id value have changed or not  && account id field is not empty naa.
                                // ContactNewMap and old map is liye use kr rahe hei naa ki sidha con.accountID kiyo ki ek paticular contact ka old accountID value and new accountID check kr rahe. 
                            for(aggregateResult agr : [select count(id) ContactCount,accountid from contact  // for loop me hei kiyoki ye query givest list<aggregateResult> as result. so we are iterating ek ek kr ke .
                                                        where accountid in :accIdSet group by accountid] )
                                {
                                        
                                    account acc = new Account();   
                                    acc.id = (id)agr.get('accountid');
                                    acc.Contact_Count__c = (integer)agr.get('contactcount');

                                    accountMap.put(acc.id,acc);

                                }

                        }
                        
                }
        // // Iterating throungh old Map of contacts and decresing  Account's Contact count value in purana  Account jisme ye contact add ed tha pahele  .  
            for(contact con2 : ContactOldMap.values())  
                {
                    accIdSet.add(con2.accountid);

                    if( ContactOldMap.get(con2.id).accountid != null)
                        {
                    
                    
                        for(aggregateResult agr : [select count(id) ContactCount,accountid from contact 
                                                    where accountid in :accIdSet group by accountid] )
                            {
                                account acc = new Account();
                                acc.id = (id)agr.get('accountid');
                                acc.Contact_Count__c = (integer)agr.get('contactcount');

                                accountMap.put(acc.id,acc);

                            }

                        }
                
                }
                                            //  map<id,account> accountMap
                update accountMap.values();  //  updating value of contact count on list of Accounts  --> accountMap.values() -- > lsit <Account > . 

        }
*/
/*_________________________________________________________________________________________________________________________________________________________________________________________________________*/
 // Bulkified trigger for contact update also to test scenirio 1 - if old accountid = null --> and now accountid is added .  scenirio 2 - if old accountid is populated  --> and now accountid is null .
public static void AfterUpdateCountContactMethod(map<Id,contact> ContactNewMap, map<Id,contact> ContactOldMap)
    {
        set<id> accIdSet  = new set<id>();     // Account  id ka set banaye
        map<id,account> accountMap = new Map<id,Account>();   // AccountMap banaye taki last me id and account ko update kr sake with updated value of Contact count 
        map<Id,Integer> AccountIDWithContactCountMap = new map<Id,Integer>();
       // Iterating throungh New Map of contacts and incresing  Account's Countact count value in new Account jisme ye contact add hua hei .
            for(Contact con : ContactNewMap.values())     // Iterating list of ContactNewMap value  --> ContactNewMap.values() return list of value of map.
                    {
                        //System.debug('contact New LastName - '+ con.LastName);
                        accIdSet.add(con.accountid);     //  adding account id of  particular contact iterating in this for loop to accIdSet.  
                       // System.debug('New account - '+ con.AccountId);
                    }   
            for(contact con2 : ContactOldMap.values())  // Iterating throungh old Map of contacts and decresing  Account's Contact count value in purana  Account jisme ye contact add ed tha pahele 
                    {
                        //System.debug('contact old LastName  - '+ con2.LastName);
                        accIdSet.add(con2.accountid);
                        //System.debug('Old account - '+ con2.AccountID);
                    }
                                   
      
            for(aggregateResult agr : [select count(id) ContactCount,accountid from contact  // for loop me hei kiyoki ye query givest list<aggregateResult> as result. so we are iterating ek ek kr ke .
                                            where accountid in :accIdSet group by accountid] )  // gives Lastest count of contact associated with account from dataBase
                    {         
                        
                        AccountIDWithContactCountMap.put((id)agr.get('accountid'),(integer)agr.get('contactcount'));
                       
                        
                    }
                   
          
            for(Contact con : ContactNewMap.values())     // Iterating list of ContactNewMap value  --> ContactNewMap.values() return list of value of map.
                    {
                            if(ContactNewMap.get(con.id).accountid != ContactOldMap.get(con.Id).accountid && ContactNewMap.get(con.id).accountid != null && ContactoldMap.get(con.id).accountid != null )
                                { 
                                    if(AccountIDWithContactCountMap.ContainsKey(con.AccountId))
                                        {
                                            
                                            account acc = new Account();
                                            acc.id = con.AccountID;
                                            acc.Contact_Count__c = AccountIDWithContactCountMap.get(con.AccountID);
                                            accountMap.put(acc.id,acc);
                                            
                                        }
                                          
                                }
                        else if (ContactNewMap.get(con.id).AccountId == null)
                                {
                                    AfterDeleteCountContactMethod(ContactoldMap.values()); //calling this method to decrease contact count from old account
                                    
                                }
                    }      
            for(Contact con3 : ContactoldMap.values())     // Iterating list of ContactNewMap value  --> ContactNewMap.values() return list of value of map.
                    {
                            if(ContactoldMap.get(con3.id).accountid != null && ContactNewMap.get(con3.id).accountid != null)
                                {  
                                    if(AccountIDWithContactCountMap.ContainsKey(con3.AccountId))
                                        {
                                           
                                            account acc1 = new Account();
                                            acc1.id = con3.AccountID;
                                            acc1.Contact_Count__c = AccountIDWithContactCountMap.get(con3.AccountID);
                                            accountMap.put(acc1.id,acc1);
                                           
                                        }   
                                
                                }
                        else if (ContactoldMap.get(con3.id).accountid == null)
                                {
                                    AfterInsertCountContactMethod (ContactnewMap.values()); //calling this method to increase contact count from new account
                                } 
                    }      
                    update accountMap.values(); 
                    
                                            
                      
                        
                
        // // Iterating throungh old Map of contacts and decresing  Account's Contact count value in purana  Account jisme ye contact add ed tha pahele  .  
      
    }

/*_________________________________________________________________________________________________________________________________________________________________________________________________________*/
 
    public static void AfterDeleteCountContactMethod(list<contact> OldContactList)
        {
            
            set<id> OldAccountIdSet  = new set<id>();
            map<id,Account> OldAccountMap = new map<id,Account>();

            for(contact ConObj : OldContactList)
                {
                                OldAccountIdSet.add(conObj.accountid);
                }
                
            for(aggregateResult agrRes : [select Accountid, count(id) ContCount from contact 
                                                where AccountId in :OldAccountIdSet group by Accountid])
                {
                    
                    account acc = new Account();
                    acc.id = (id)agrRes.get('accountid');
                    acc.Contact_Count__c = (integer)agrRes.get('ContCount');
                    

                    OldAccountMap.put(acc.id, acc);
                   

                }
             
                    update OldAccountMap.values();

        }

/*_________________________________________________________________________________________________________________________________________________________________________________________________________*/
 // Question :-Prevent user to add more then 5 contacts to a single account .
                // Before Insert
 Public static void PreventMoreThen5ContactInsert (List<Contact> ContactNewList)
    {
try {
    

    Set<Id> AccountIdSet = new Set<Id>();
    Map<ID, Integer> AccountIdContactCountMap = new Map<ID, Integer>();
    Integer ExistingContactCount= 0;
    Integer NewContactCount = 0;
        for(Contact con : ContactNewList)
            {
                if(con.AccountId != null)
                    {
                        AccountIdSet.add(con.Accountid); 
                    }
            }


        for(AggregateResult agr : [Select count(id) contactCount, AccountId from Contact
                                    where AccountId IN :AccountIdSet Group by AccountId])
            {
                AccountIdContactCountMap.put((id)agr.get('AccountId'),(Integer)agr.get('contactCount'));
                
            }
        for(Contact con : ContactNewList)
            {
                if(AccountIdContactCountMap.ContainsKey(con.AccountId))
                {
                    ExistingContactCount = AccountIdContactCountMap.get(con.AccountId);                                
                    NewContactCount = ExistingContactCount + 1; //for current contact that is getting inserted.        
                }

                if(NewContactCount > 5)
                    {
                        con.addError('Accout already have 5 contact associated with it');
                    }
                else
                    {
                        AccountIdContactCountMap.put(con.Accountid,NewContactCount);
                    }
            }

        } catch (Exception e) 
        {
            System.debug(e.getMessage());
        }

    } // End of PreventMoreThen5ContactInsert method


/*_________________________________________________________________________________________________________________________________________________________________________________________________________*/

Public static void PreventMoreThen5ContactUpdate (map<id,contact> NewContactMap, map<id,contact> OldContactMap)
    {
try {
    

    Set<Id> AccountIdSet = new Set<Id>();
    Map<ID, Integer> AccountIdContactCountMap = new Map<ID, Integer>();
    Integer ExistingContactCount= 0;
    Integer NewContactCount = 0;
        for(Contact con : NewContactMap.values())
            {
                if(con.AccountId != null)
                    {
                        AccountIdSet.add(con.Accountid); 
                    }
            }
            for(Contact con : oldContactMap.values())
            {
                if(con.AccountId != null)
                    {
                        AccountIdSet.add(con.Accountid); 
                    }
            }


        for(AggregateResult agr : [Select count(id) contactCount, AccountId from Contact
                                    where AccountId IN :AccountIdSet Group by AccountId]) // gives Lastest count of contact associated with account from dataBase
            {
               
                AccountIdContactCountMap.put((id)agr.get('AccountId'),(Integer)agr.get('contactCount'));
                
            }
        for(Contact con : NewContactMap.values())
          // trigger.new /trigger.newMap --> hota hei agar update krne se yaa insert krne se rokna hei tho  
            {

                if(NewContactMap.get(con.id).accountid != OldContactMap.get(con.id).accountid && NewContactMap.get(con.id).accountid != null)
                {
                    if(AccountIdContactCountMap.ContainsKey(con.AccountId)  )
                    {
                        ExistingContactCount = AccountIdContactCountMap.get(con.AccountId);                                
                        NewContactCount = ExistingContactCount + 1; //for current contact that is getting inserted.        
                    }
    
                    if(NewContactCount > 5)
                        {
                            con.addError('Accout already have 5 contact associated with it');
                        }
                    else
                        {
                            AccountIdContactCountMap.put(con.Accountid,NewContactCount);
                        }  
                }

            }

        } catch (Exception e) 
        {
            System.debug(e.getMessage());
        }

    } // End of PreventMoreThen5ContactInsert method




/*_________________________________________________________________________________________________________________________________________________________________________________________________________*/
/**
    Question -  When a new contact is inserted or updated 
                prevent it from getting save if 
condition 1 : There is already existing contact with same email address  + phone (combined) in the system.

*/

// wrong code 

Public static void PreventDuplicateContactInsertOrUpdate(Map<ID,Contact> ContactNewMap, Map<Id,Contact> ContactOldMap)
    {

        Map<Id,String> ContactAndEmailPhoneMap = new Map<Id,String>();
        Map<Id,String> ExistingContactIDAndEmailPhoneMap = new Map<Id,String>();
        for(Contact con : ContactNewMap.values())
            {
                if(con.Email != null && con.Phone != null)
                    {
                        String EmailPhone = con.Email + con.Phone;
                        ContactAndEmailPhoneMap.put(con.id,EmailPhone);
                    }
            }
           
           List<Contact> ExistingContactList = [Select Id , Email , Phone from Contact ];
            for (Contact Existingcon  : ExistingContactList)
            {
                String ExistingEmailPhone = Existingcon.Email + Existingcon.Phone;
                ExistingContactIDAndEmailPhoneMap.put(Existingcon.Id, ExistingEmailPhone);
            }

            for(Contact ConObj : ContactNewMap.values())
            {

                if(ContactNewMap.get(ConObj.id).Email != ContactOldMap.get(ConObj.id).Email || ContactNewMap.get(ConObj.id).Phone != ContactOldMap.get(ConObj.id).Phone)
                    {
                        if(ExistingContactIDAndEmailPhoneMap.get(ConObj.id) == ContactAndEmailPhoneMap.get(ConObj.id))
                            {
                                System.debug('indide last loop');
                                ConObj.addError('Contact with same email and phone already exists in the system');
                            }
                       
                        {

                        }
                    }
                    
            }
    }










/*_________________________________________________________________________________________________________________________________________________________________________________________________________*/


/*_________________________________________________________________________________________________________________________________________________________________________________________________________*/
 
}// End_class