public with sharing class SearchRecordController {
    
    Public string ObjectName {get;set;}
    Public String TextInput{get;set;}
    public list<Sobject> ResultList {get;set;}

    public SearchRecordController() {

    }

    public void search()
    {
        TextInput = '%'+TextInput+'%';
        string Query  = 'select id,name from'+ObjectName+'where name like :TextInput';

       ResultList = Database.query(Query);
    }

}