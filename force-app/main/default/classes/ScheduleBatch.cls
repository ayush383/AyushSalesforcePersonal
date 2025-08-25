public class ScheduleBatch  implements Database.Batchable<SObject> {
    
    // same code as in Demo Batch class 
public Database.QueryLocator start(Database.BatchableContext bc){
      return Database.getQueryLocator('SELECT id,name from Account') ; 
    }
    public void execute(Database.BatchableContext bc,List<Account> subListFromStartMethod){
        //logic to process all  records
        for(Account acc : subListFromStartMethod){
            acc.name = 'Batch update - ' + acc.Name;
        }
        UPDATE subListFromStartMethod;
    }
    public void finish(Database.BatchableContext bc){
        //post process logic
        System.debug('@@ Batch job completed');
    }
    
}