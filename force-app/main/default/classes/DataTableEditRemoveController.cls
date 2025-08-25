public class DataTableEditRemoveController {

     public List<Lead> lea { get; set; }
  
   //used to get a hold of the account record selected for deletion
   public string SelectedLeadId { get; set; }
  
   public DataTableEditRemoveController() {
       //load account data into our DataTable
       
      LoadData();
   }
  
  // we crea creating this method again to reload page at end of delete method.
   private void LoadData() {
       lea = [Select id, name, Company,OwnerId,Status,MobilePhone from Lead order by createddate desc limit 50];
   }
   
  
   public void DeleteLead()
   {
      // if for any reason we are missing the reference 
      if (SelectedLeadId == null) {
      
         return;
      }
     
      // find the account record within the collection
      Lead tobeDeleted = null;
      for(Lead l :lea )
       if (l.Id == SelectedLeadId) {
          tobeDeleted = l;
          break;
       }
      
      //if account record found delete it
      if (tobeDeleted != null) {
       Delete tobeDeleted;
      }
     
      //refresh the data
     LoadData();  // we can also use pagereference to return to that page 
    
   }    
    
    
}