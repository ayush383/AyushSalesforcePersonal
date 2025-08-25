public  class CurrencyConverterClass 
{
  public static Decimal ConvertCurrencyToINR(decimal usd)
  {
    Decimal inr = 0.0;
    http h = new http();                   // creating instamce of http class
    httpRequest req = new httpRequest();   // creating instance of httpRequest class
    req.setendPoint('https://api.freecurrencyapi.com/v1/latest?apikey=fca_live_Mqlgm0LlcJkZpC3aYDS5vhloEEoXd8LBqpLV5mEP&currencies=EUR%2CUSD%2CCAD%2CINR');
    req.setMethod('GET');
    httpResponse res = h.send(req);    // creating instance of httpResponse in this we will save response 
                                       // send method of http class is used to send request and capture the response .
    Map<string,object> JsonBody = (map<string,object>) json.deserializeuntyped(res.getBody()); //res.getBody():This method fetches the raw JSON response as a string.
   /*JSON.deserializeUntyped:Converts the JSON string into an untyped Apex object, which is a combination of: Map<String, Object> for JSON objects List<Object> for JSON arrays.
   JSON object is a collection of key-value pairs enclosed in curly braces {}. Keys are strings, and values can be strings, numbers, booleans, arrays, or other JSON objects.
    JSON array is an ordered list of values enclosed in square brackets []. Values can be strings, numbers, booleans, arrays, or other JSON objects.
   */
   Map<string,object> nMap = (map<string,object>)JsonBody.get('data');
 /*                   -------- typecasting ------
    JsonBody.get('data'):Extracts the value associated with the data key, which is another map of currency rates.
                          The result is cast to Map<String, Object> and assigned to nMap.

*/
    Decimal conversionRate = (Decimal)nMap.get('INR');

    inr = usd * conversionRate;


    System.debug(inr);

    return inr;
  }
    
// jasonbody --> 
//{data=
//{CAD=1.3551601434, EUR=0.9223101036, INR=82.7430207501, USD=1}} 2 nested jason so we required 2 map

}



/* ___________________ For Reference _____________________________________

________________________Parsing  Json in diffrent data type of apex _________________________________________________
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

String jsonString = '{"key": "value"}';
MyClass myObject = (MyClass) JSON.deserialize(jsonString, MyClass.class);
 ______________________________________________________________________________________________

 Diffrence Between JSON.deserializeUntyped(response.getBody()); vs JSON.deserialize(response.getBody(), MyClass.class);



JSON.deserializeUntyped(response.getBody());

Purpose: This method is used to parse JSON when you don't have a predefined Apex class or data structure.

Output: It returns a Map<String, Object> or List<Object>. The top-level data structure in the JSON response determines whether it returns a Map (for JSON objects) or List (for JSON arrays).

Usage: This method is useful when the JSON structure is dynamic, or you want a flexible way to traverse the JSON data without rigidly defined classes.

2. JSON.deserialize(response.getBody(), MyClass.class);

Purpose: This method is used when you have a specific Apex class (MyClass) that represents the JSON structure.

Output: It returns an instance of MyClass, populated with values parsed from the JSON response.

Usage: This method is ideal when you know the JSON structure in advance, and you want to leverage strongly typed Apex classes to access the data with dot notation.

*/