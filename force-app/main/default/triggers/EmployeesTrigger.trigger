trigger EmployeesTrigger on employee__c (before insert, after Insert, after update) 
{

    switch on trigger.operationType {
        when after_Insert 
        {
            EmployeesTriggerHandler.AfterInsertMaxAndMinSalaryCalculator(trigger.new); 
        }

        when after_Update 
        {
            EmployeesTriggerHandler.AfterUpdateMaxAndMinSalaryCalculator(trigger.newmap,trigger.oldMap); 
        }

        when After_Delete 
        {
            EmployeesTriggerHandler.AfterDeleteMaxAndMinSalaryCalculator(trigger.old); 
        }
        when else {
            
        }
    }

}