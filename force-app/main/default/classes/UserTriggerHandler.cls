public with sharing class UserTriggerHandler 
{
 /*__________________________________________________________________________________________________________________________________________________________________________________*/  
 /* Question -
            When a user is updated in Salesforce, 
            an email should go out to their Manager with the total number of Accounts owned by his subordinate 

            and number of contacts associated to each Account, as shown.as below Email Format : 
            Total Account owned by 
            <User Full Name> is 3. 
            A - 10 
            B - 10 
            C - 10 
            Note: A.B, C are accounts and 10 is the total number of contacts.

 */
    Public static void CountAccountForUser(list<user> newUserList, map<id,user> oldUserMap)
        {
            integer TotalAccount = 0;
            Map<string,Integer> AccountAndItsContactCount = new map<string,Integer>();
            for(user usr : newUserList)
            {
                String Username = usr.name;
                
                if(usr.Name != oldUserMap.get(usr.id).Name || usr.ManagerId != oldUserMap.get(usr.id).ManagerId)
                {
//                  to find number of account associated with this user 
                           
                    list<Account> AccList = [select id, name, (select id from contacts) from Account where OwnerId = :usr.id];

                    TotalAccount = AccList.size();
//                  puting value inse map each account name , contact count
                    
                    for(Account acc : AccList)
                        {
                            AccountAndItsContactCount.put(acc.name, acc.contacts.size());

                        }
//              checking if manager is present for this user or not . agar check nahi krenge tho agar first user ka manager nahi hei tho queryException throw krega.

                            if(usr.managerid != null)
                            {
                            user Manager = [select id, Email from user where id = :usr.ManagerId];
//               creating mail body and    sending mail to manager
                                String emailBody = 'Total Account owned by ' + userName + ' is ' + TotalAccount + '.\n';
                                for (string accName : AccountAndItsContactCount.keyset())
                                {
                                    emailBody = emailBody + accName + ' - ' + AccountAndItsContactCount.get(accName) + '\n';
                                }
                                Messaging.SingleEmailMessage mail = new Messaging.singleEmailMessage();
                                mail.setToAddresses(new string[]{Manager.Email});
                                mail.setSubject('Account and Contact Summary for ' + Username);
                                mail.setPlainTextBody(emailBody);
                                Messaging.sendEmail(new messaging.singleEmailMessage[]{mail});
                                System.debug('mail was send sucessfullly');
                            }
                }// end of if

            }// end of for

        } // end of CountAccountForUser method


 /*__________________________________________________________________________________________________________________________________________________________________________________*/  

  /*__________________________________________________________________________________________________________________________________________________________________________________*/  
 
        // chat gpt answer

    public static void handleUserUpdate(User updatedUser) {
        // Get the user's full name
        String userName = updatedUser.Name;

        // Query for the accounts owned by this user
        List<Account> accounts = [SELECT Id, Name, (SELECT Id FROM Contacts) FROM Account WHERE OwnerId = :updatedUser.Id];

        Integer accountCount = accounts.size();
        Map<String, Integer> accountContactCounts = new Map<String, Integer>();
        for (Account acc : accounts) {
            accountContactCounts.put(acc.Name, acc.Contacts.size());
        }

        // Get the manager's email
        User manager = [SELECT Id, Email FROM User WHERE Id = :updatedUser.ManagerId LIMIT 1];

        if (manager != null) {
            // Create the email body
            String emailBody = 'Total Account owned by ' + userName + ' is ' + accountCount + '.\n';
            for (String accountName : accountContactCounts.keySet()) {
                emailBody = emailBody + accountName + ' - ' + accountContactCounts.get(accountName) + '\n';
            }

            // Send email to the manager
            Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
            mail.setToAddresses(new String[] { manager.Email });
            mail.setSubject('Account and Contact Summary for ' + userName);
            mail.setPlainTextBody(emailBody);
            Messaging.sendEmail(new Messaging.SingleEmailMessage[] { mail });
            
        }
    }




 /*__________________________________________________________________________________________________________________________________________________________________________________*/  
 


} // End Of class