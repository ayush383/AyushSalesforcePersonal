trigger AccountPracticeTrigger on Account (before insert, before update, before delete, after insert, after update, after delete, after undelete ) 
{

if (trigger.isbefore && trigger.isdelete)
{



  // AccountActionHandler.PreventAccDelContactPresent(trigger.old);

}



























    
// if Account rating is Hot type is mandatory 

// if(trigger.isbefore && trigger.isinsert)

// {

// for(account a : trigger.new)
// {
 
//     if(a.Rating == 'hot' && a.type == null)  // null - no value  while '' means empty string . therefore null != '' in apex        {
//         a.addError('validation form Trigger  Type cannot be empty if Rating is hot ');

//     }



// }

// if(trigger.isbefore && trigger.isbefore)

// {

// for(account a : trigger.new)
// {
 
//     if(a.Rating == 'hot' && a.type == null)  // null - no value  while '' means empty string . therefore null != '' in apex        {
//         a.addError('validation form Trigger  Type cannot be empty if Rating is hot ');

//     }



// }


}