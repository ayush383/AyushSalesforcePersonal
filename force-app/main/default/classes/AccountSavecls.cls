public class AccountSavecls {

    public Account actObj{get;set;}  //property of account object getters and setters  method
    
    // by defining getter and setter method we make these variables/objects apex property then only it can be used in vfpage
    
    //then we have to instantiate the object using constructer
    
    public AccountSavecls(){


        actObj = new Account();
        


//or
      //  Account a = new account();
       // this.actObj = a;
        
        
        
    }
    
  /*  
    public pagereference saveAccount(){              //for navigation and we have to use pagerefrence as a return type
        insert actObj;                              // saveAccount is a method for saving the account record
        return new pagereference('/'+actObj.Id);     // after saving it will take us to account deail page using account id  '/' is used for base url
    }                           
    
    
*/
// to create contact automatically when account is created
    public pagereference saveAccount(){              
        insert actObj;     
       list<contact> conList = new list<contact>();
        contact con = new contact();
        con.lastname = actObj.name;
        con.accountid = actObj.id;
        conlist.add(con);
        insert conList;
        return new pagereference('/'+actObj.Id);     

       
    }                           
    
    
}