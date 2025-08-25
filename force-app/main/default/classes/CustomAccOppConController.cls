public with sharing class CustomAccOppConController {

public Account accObj{get;set;}
public contact ConObj{get;set;}
public opportunity OppObj{get;set;}
public list<account> accList{get;set;}   // to use in page block table to show account list
public list<contact> ConList{get;set;}
public list<opportunity> OppList{get;set;}
    public CustomAccOppConController()
     {
        accObj = new account();
        ConObj = new contact();
        OppObj = new opportunity();

        /*
        When you create accObj, ConObj, and OppObj in the constructor, they are available for binding to the Visualforce page using expressions like:

            <apex:inputField value="{!accObj.Name}" />
            Since Visualforce directly interacts with these objects, creating them in the constructor ensures they are initialized before the page loads.

        */

accList = [select name ,numberofEmployees,type,rating from account order by createddate desc limit 5];
ConList = [select LastName,AccountId,Phone,email,createddate from contact order by createddate desc limit 5];
OppList = [select name, stagename, amount, AccountId, closedate from opportunity order by createddate desc limit 5];
// getting data in acclist to show on vf page   

    }


   

public pagereference PressToSave()
{
   



                                                                                                /*
                                                                                                    accObj = new account();
                                                                                                    ConObj = new contact();
                                                                                                    OppObj = new opportunity();

                                                                                                If the objects are only created in PressToSave(), they won’t exist when the page initially loads.
                                                                                                Visualforce will throw a Null Pointer Exception because it has no object to bind to.
                                                                                                */

    insert accObj;

    ConObj.accountid = accObj.id;
    OppObj.accountid = accObj.id;

    insert ConObj;
    insert OppObj;
    
   
    


    string pgref = 'https://quinnox-d-dev-ed--c.vf.force.com/apex/AccOppConCreatePage';
   return new pagereference(pgref);
}



}