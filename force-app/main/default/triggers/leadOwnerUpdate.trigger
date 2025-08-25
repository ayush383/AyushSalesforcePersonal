trigger leadOwnerUpdate on Lead (before update) {
    
    
     
    if (Trigger.isBefore) {
    if (Trigger.isInsert) {
      // Call class logic here!
    } 
    if (Trigger.isUpdate) {
      
        
        for (Lead l : Trigger.new) {
        
        
        l.OwnerId = UserInfo.getUserId();
       
    }
   
        
    }
    if (Trigger.isDelete) {
      // Call class logic here!
    }
  }

  if (Trigger.isAfter) {
    if (Trigger.isInsert) {
      // Call class logic here!
    } 
    if (Trigger.isUpdate) {
      // Call class logic here!
    }
    if (Trigger.isDelete) {
      // Call class logic here!
    }
  }
    
    
    
    
 
    
    
    
    
    
    
    
    
    
    
    
    
  
    
   }