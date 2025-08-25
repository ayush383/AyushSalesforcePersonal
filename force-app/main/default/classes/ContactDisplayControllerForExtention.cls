public with sharing class ContactDisplayControllerForExtention 
{

private ApexPages.StandardController stdController;  // standard controller ka save method use krne ke liye 

Public list<contact> conList {get;set;}
public Account acc {get;set;}

    public ContactDisplayControllerForExtention(ApexPages.StandardController sc) 
    {

   this.stdController = sc;    // object is liye bana rahe taki standard controller ka save method use kr sake
   // Account acc = (Account)sc.getRecord();
    ConList = [select LastName,AccountId,Phone,email,createddate from contact order by createddate desc];



    }

// using standard controller save method to save the record

Public pagereference save()      // this save method will override the standard save method as this is first extention class (verified).
    {

        pagereference saveResult = stdController.save();

        string pgref = 'https://quinnox-d-dev-ed--c.vf.force.com/apex/AccountCreationStandardController';

        return new pagereference(pgref);


    }
        
//  custome save method - 

// public PageReference save() {
//     try {
//         upsert acc;
//         ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM, 'Account saved successfully!'));
//     } catch (Exception e) {
//         ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, 'Error: ' + e.getMessage()));
//     }
    
//     string pgref = 'https://quinnox-d-dev-ed--c.vf.force.com/apex/AccountCreationStandardController';

//         return new pagereference(pgref);
// }
  

}