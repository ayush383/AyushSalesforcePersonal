// aim - when account is created--> after insert trigger triggers --> then it will call this queueable class --> to create contact with same last name of account name .


Global class ContactCreationQueueable implements Queueable {

    list<account> accListToCreateContact;
 public ContactCreationQueueable(list<account> ExpectedAccountFromTrigger)      // creating parametrised counstructor as this class is taking 
                                                                                //parameter list of account i.etrigger.new from trigger 
                                                                             
 {
        
        this.accListToCreateContact = ExpectedAccountFromTrigger ;
        
    }
    
 public void execute(Queueablecontext qc)
 {
    list<contact> contactList = new list<contact>();
  
        for (account acc:accListToCreateContact)
        
        {
          contact con = new contact();
            con.AccountId = acc.id;
            con.LastName  = acc.Name;
            contactList.add(con);
            
        }    
		insert contactList;
	        
        
        
        
    }
    

}