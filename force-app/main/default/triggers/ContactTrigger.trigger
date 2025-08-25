trigger ContactTrigger on contact (before insert, before update, before delete, after insert, after update, after delete, after undelete) 
{

if(trigger.isBefore){

    if(trigger.isInsert)
    {
       // ContactTriggerHandler.PreventMoreThen5ContactInsert(trigger.new);
     //  ContactTriggerHandler.PreventDuplicateContactInsertOrUpdate(trigger.newMap, trigger.oldMap);
    }
    if(trigger.isUpdate)
    {
      //  ContactTriggerHandler.PreventMoreThen5ContactUpdate(trigger.newmap, trigger.oldMap);
      ContactTriggerHandler.PreventDuplicateContactInsertOrUpdate(trigger.newMap, trigger.oldMap);
    }
    if(trigger.isDelete){

    }
}
/*
if(trigger.isAfter){

    if(trigger.isInsert){

        ContactTriggerHandler.AfterInsertCountContactMethod(trigger.new);

    }
    if(trigger.isUpdate){
        ContactTriggerHandler.AfterUpdateCountContactMethod(trigger.newMap , trigger.oldMap);


    }
    if(trigger.isDelete){
        ContactTriggerHandler.AfterDeleteCountContactMethod(trigger.old);

    }
    if(trigger.isunDelete){

    }

    }
*/
   // Alternate of above chain if condition   --> Switch + operationType

switch on trigger.operationType {
    when After_insert 
    {
        ContactTriggerHandler.AfterInsertCountContactMethod(trigger.new);
    }

    when After_Update
    {
        ContactTriggerHandler.AfterUpdateCountContactMethod(trigger.newmap, trigger.oldMap);
    }
    when After_Delete
    {
        ContactTriggerHandler.AfterDeleteCountContactMethod(trigger.old);
        System.debug('after delete');
    }

    
    when else {
        
    }
}














}