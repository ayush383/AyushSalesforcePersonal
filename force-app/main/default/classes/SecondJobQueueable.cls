public class SecondJobQueueable implements Queueable {
    
    public void execute (QueueableContext qCntx){
        
        
        DELETE [SELECT id from contact WHERE createddate = LAST_YEAR];
        
       
    }

}