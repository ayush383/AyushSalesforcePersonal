public class FirstJobQueueable implements Queueable{ 
    public void execute(QueueableContext qContx)
    {
        DELETE [SELECT id from contact where Name like '%ToDelete%']; 
        
         //chain any job if you want
       // system.enqueueJob(new SecondJobQueueable());
    }
    
}