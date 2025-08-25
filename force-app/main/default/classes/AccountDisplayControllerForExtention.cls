public class AccountDisplayControllerForExtention {

 private ApexPages.StandardController stdController;  //overridding save method of standard controller account to include pagrrefrence 
    
    public List<Account> accountList{get;set;}
  
    public account accObj{get;set;}
    
    
    public  AccountDisplayControllerForExtention(ApexPages.StandardController sc) // this constructor has this parameter as it is extended  with standard controller 
    {
       accountList = [select id,name,type,rating,createddate from Account order by createddate desc  limit 15];
        
        this.stdController = sc;
	

    }

    public  AccountDisplayControllerForExtention(AccountSavecls AC)  // this constructor is created as i am extending this with custom controller Accountsavecls
    {
      accountList = [select id,name,type,rating,createddate from Account order by createddate desc  limit 15];
       
     
   }



    
    public pagereference save(){
       
        
		
      PageReference saveResult = stdController.save();
       
  string pageref = 'https://quinnox-d-dev-ed--c.vf.force.com/apex/AccountCreationStandardController';
      return new pagereference(pageref); 
    
    }
    
    //ApexPages.StandardController sc
}