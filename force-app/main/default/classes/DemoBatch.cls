public class DemoBatch implements Database.Batchable<SObject>{
    public Database.QueryLocator start(Database.BatchableContext bc){     // return type of this method here is Database.QueryLocator
     // global Iterable<sobject> start(Database.BatchableContext bc)     // another exmaple of diffrent return type here we will get sobject type return type from this method                                                                  
        
        Datetime last24hour = system.now().adddays(-1);
       // String query  = 'SELECT id,name from Account where createddate >= :last24hour';                      
     // return Database.getQueryLocator(query) ;                       //Database.getQueryLocator(query) is used when we are getting large no of data
                  //or 
        //return Database.getQueryLocator([SELECT id,name from Account where createddate >= :last24hour]);
        //or
        return Database.getQueryLocator('SELECT id,name from Account where createddate >= :last24hour') ;
    }
    public void execute(Database.BatchableContext bc,List<Account> subListFromStartMethod){
        //logic to process all  records
        for(Account acc : subListFromStartMethod){
            acc.name = 'Batch update - ' + acc.Name;
        }
        UPDATE subListFromStartMethod;
        }
       
       // delete subListFromStartMethod;
        
    

        //Edited 
    
    public void finish(Database.BatchableContext bc)
    {
      system.debug('batch finished');
    }
    
}