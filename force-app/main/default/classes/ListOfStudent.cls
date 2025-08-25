public class  ListOfStudent{
    public static void getStudentDetails(){
        List<student__c > listOfStudent = [SELECT Id, Name, Age__c, email__c from student__c limit 5];
        for (student__c  stu : listOfStudent){
            String NameandEmail = ' Name is : ' + stu.Name + ' and email is: ' + stu.email__c;
            system.debug(NameandEmail);
        }
    }
}