Global class LeadUpdBatch implements Database.Batchable <sobject>,schedulable
{
    global Database.Querylocator start(database.batchablecontext bc)
    {
        string squery = 'select name from lead where name like \'%betty%\' ';
        return database.getquerylocator(squery);
    }
 
    global void execute(database.batchablecontext bc, list<lead>lList)
    {
        for(lead l : lList){
            
            l.Status = 'Closed - Not Converted';
            
        }
        update lList;
    }
    
    global void finish(database.batchablecontext bc)
    {
Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
String[] toAddresses = new String[] {'ayush.quinnox@gmail.com'};
mail.setToAddresses(toAddresses);
mail.setSubject('Subject of the email');
mail.setPlainTextBody('Body of the email');

// Send the email
Messaging.SendEmailResult[] results = Messaging.sendEmail(new Messaging.SingleEmailMessage[] { mail });

// Check if the email was sent successfully
if (results[0].success) {
    System.debug('Email sent successfully');
} else {
    System.debug('Failed to send email. Error: ' + results[0].errors[0].getMessage());
}
    }
    
    // execute method of schedulable interface 
    
    public void execute(schedulablecontext sc)   // now LeadUpdBatch has two method named execute but has diffent parameters 
    {                                            // so it will be called based on parameters passed while calling
        
	LeadUpdBatch lb = new LeadUpdBatch();
	database.executeBatch(lb); 
        
    }
    
    //next step  --  setup --> apex class --> schedule apex --> set frequency
    
}