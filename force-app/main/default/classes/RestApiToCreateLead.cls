@RESTResource(URLMapping ='/CreateLead/')
Global class RestApiToCreateLead {

// for get method client send information of getting data in header . so we don't need jasonparser class to parse the data.
 /*  Get Method to send Details whose object name and record id we are getting through header   */

@httpGEt
global static string GetAccountDetail()                            //              header 
  {                                                                //    key                  value
                                                //map<string ,string>   objectName           student__c                       
    try{                                      //  map<string , id >      id             a025g000002ftCTAAY

    String objName;                           
    Id i;                               //RestContext.request provides information about the incoming HTTP request made to the Salesforce REST API endpoint.
                                       //RestContext.response provides an interface to manipulate the outgoing HTTP response from the Salesforce REST API endpoint.

    RestRequest req = RestContext.request;   // Creating instance of the RestRequest class, which contains methods to access and manipulate the request data.
    RestResponse res = RestContext.response;  // creating instance of RestResponse class, which contains methods  to set response status codes, headers, and response body content.
    
    objName = req.headers.get('objectName');   //req.header return value in map<key,value> pair 
     I      = req.headers.get('id');            // and map has get(key); method to return value 
                                      // here both key is in '' because key type is string 'objectname' 'id'

     string qr = 'select name,RollNo__c from ' +objName+' where id = :i' ;  //do not include :objname inside single quotes because it represents the object name directly, not a bind variable. 
                                                                  // whereas In the case of :recordId, it's being used as a bind variable
     sobject s = DataBase.query(qr);         //sobject s = DataBase.query(qr); -  It assumes that the query will return exactly one record. If the query returns multiple records, Salesforce will throw a QueryException at runtime
                                            //wereas, List<sObject> llist = Database.query(qr); - It can hold multiple records returned by the query. This approach is appropriate when you expect the query to return zero, one, or multiple records.
                                                   // or    //  List<SObject> slist = Database.query(qr); as it will return only one record
                                                       // SObject s = slist[0];
     map<string,string> responseMap = new map<string,string>();       // json.serialize(responseMap); takes map as and argument. Map easy hota json me badalna is liye .                                                         //  string sname = (string)s.get('name');
     responseMap.put('Name',(string)s.get('name'));     // sobject se field value nikalne ka tarika. don't forget ' 'kiyoki fieldname tho hume string hi hota naa object me is liye 
     responseMap.put('RollNo',(string)s.get('RollNo__c'));
     string jResponse = json.serialize(responseMap);     // json.serialize  map ko jason me convert kr diya 
     
    
     //or
     // string jresponse = '{\"name\" : \"'+ s,get('name')+ '\"}';

     return jResponse;     // Get method return json  -- json is  a string type .String jsonString = '{"key": "value"}';

}

catch(exception e)
    {
        return e.getMessage();

    }

} 
  
/*  Post method to gesave lead Details send by other Api in body of request  and saving its details in lead object  */
@HTTPpost    
Global Static string LeadcreateMethod()  
    {                                       //This method is because static methods can be invoked without requiring an instance of the class, which is necessary when Salesforce handles incoming HTTP requests to invoke your REST services
                                            // return type is json and json is string 
    string fname, lname , comp;
    string keyField , valueField ;

       RestRequest req =  Restcontext.request;    // Creating instance of the RestRequest class, which contains methods to access and manipulate the request data.
       RestResponse res  = Restcontext.response; // creating instance of RestResponse class, which contains methods  to set response status codes, headers, and response body content.
       string JSONbody = req.requestBody.toString(); // RestRequest class method to get body from request in form of json(string) and save this in jasonbody variable
       // till here  jasonBody has this value { "FirstName":"mojo" , "LastName":"jojo","Company":"Fangirl"} in form of string 

       // now we need to parse this jasonBody  so that we can get jason values like FirstName = mojo
       // to parse jason apex has prebuilt class called JSONParser. it has many methods like nextToken(),getCurrentToken() . that we can use to parse this jason 
       JSONParser parser = json.createParser(JSONbody); // passing jsonbody to jasonParser class.

       // token :- { "FirstName":"mojo" , "LastName":"jojo","Company":"Fangirl"  + End_Object token}
       //          ----token 1--------    ----token 2 -----   ----token 3 ---    --End_Object--
     // every token has fied name and field value 
               
     while(parser.nextToken()!= null )

     {
        if(parser.getCurrentToken()!= JSONToken.END_Object)
        {

            keyField = parser.getCurrentName();
            valueField = parser.getText();

            if(keyField == 'FirstName')   // == checks value of key == 'Firstname' or not
            {
                fname = valueField;      // =  assign value of value to fname 
            }
        else if(keyField == 'LastName')
            {
                lname = valueField ;
            }
        else if(keyField == 'Company')
            {
                comp = valueField;
            }

        }

     }

     lead lea = new lead(FirstName = fname , LastName = lname , Company = comp);

     insert lea;

     
        return 'Lead creation success :-'+' '+ lea.id;
    
    }

}


/*
 ********************* for Reference *****************************************
***************** RestRequest and  RestResponse class **************************
RestRequest req = RestContext.request;
RestResponse res = RestContext.response;
----------------------------------------------------------------------------------------------------------------

httpRequest class method 
Request Methods

request.setEndPoint();
request.setMethod();
request.setHeader('content-type','application/json');
request.getBody();
request.setBody();
----------------------------------------------------------------------------------------------------------------

httpResponse class method 
Response Methods 

response.setStatusCode(200);
response.getStatusCode();
Response.setBody('{"json":"it is json"}');
response.addHeader('content-type','application/json');
response.responseBody(blob.valueof('"message":"response Body Content"'))
----------------------------------------------------------------------------------------------------------------


methods of RestRequest Class
// Accessing request parameters
String paramValue = req.params.get('paramName');

// Accessing request headers
String headerValue = req.headers.get('Header-Name');

// Accessing request body
String requestBody = req.requestBody.toString();
----------------------------------------------------------------------------------------------------------------

// Manipulating response
res.statusCode = 200;
res.setBody('{"data":{"CAD":1.3551601434,"EUR":0.9223101036,"INR":82.7430207501,"USD":1}}'); // sending json in string format.
res.addHeader('Content-Type', 'application/json');
res.responseBody = Blob.valueOf('{"message": "Response body content"}');

________________________Storing Json in diffrent data type of apex _________________________________________________
______String:_____
JSON data can be stored as a string. 

String jsonString = '{"key": "value"}';

____Map_____

We can parse JSON into a map using the JSON.deserializeUntyped(jsonString)
String jsonString = '{"key": "value"}';
Map<String, Object> jsonMap = (Map<String, Object>) JSON.deserializeUntyped(jsonString);
                              ---typecasting---------                     
_____Custom Apex Classes ______

If we have a predefined JSON structure, you can create custom Apex classes to represent that structure.
Then we can use JSON.deserialize method to parse JSON into instances of these classes.


public class MyClass {
    public String key { get; set; }
}
__________ List ___________________________
String jsonString = '{"key": "value"}';
list<Account> acclist= list<Account>JSON.deserialize(jsonString, list<Account>.class);

String jsonString = '{"key": "value"}';
MyClass myObject = (MyClass) JSON.deserialize(jsonString, MyClass.class);
 ______________________________________________________________________________________________

----------------------------- JSON.deserialize method -------------------------------------------

JSON.deserialize method is used to deserialize JSON-formatted strings into Apex objects. This method allows you to convert
JSON data into instances of custom Apex classes or primitive data types.

syntax - 
public static Object deserialize(String json, Type apexType)

______JSON into a custom Apex class:_____

public class MyClass {
    public String key { get; set; }
}

String jsonString = '{"key": "value"}';
MyClass myObject = (MyClass) JSON.deserialize(jsonString, MyClass.class);
                 --typecasting--                                        ----------------

_______json to other  dataType like  list or map_______

String jsonArray = '[1, 2, 3]';
List<Integer> intList = (List<Integer>) JSON.deserialize(jsonArray, List<Integer>.class);
                                                                  -----------------------
String jsonMap = '{"key1": "value1", "key2": "value2"}';
Map<String, String> stringMap = (Map<String, String>) JSON.deserialize(jsonMap, Map<String, String>.class);
                                                                              ----------------------------



*/