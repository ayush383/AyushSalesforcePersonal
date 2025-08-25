public with sharing class QueryPageController
 {

public string TextQuery{get;set;}
public List<SObject> ResultList{get;set;}



    public QueryPageController()
    {

       
    }

public void search()

{
try{
    System.debug('TextQuery'+TextQuery);
    ResultList = Database.query(TextQuery);
    System.debug('ResultList'+ResultList);

}
catch(exception e){
 
    
}


}





}