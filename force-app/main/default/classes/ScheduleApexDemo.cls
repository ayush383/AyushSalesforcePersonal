public class ScheduleApexDemo implements Schedulable{
    
    public void execute(SchedulableContext sc){
        Database.executeBatch(new TestScheduleBatch());
    }

}