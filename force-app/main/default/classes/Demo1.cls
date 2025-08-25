@RESTResource(URLMapping='/CreateContact/')

Global class Demo1 
{

@HTTpPost
Global static String ContactCreateMethod()
{

    try{
String lName,PNumber,EMail;
String KeyField , ValueField;

RestRequest req = Restcontext.request;
RestResponse res = RestContext.response;

String JSONBody = req.requestbody.toString();


jsonParser Parser = Json.createParser(JSONBody);


while(parser.nextToken()!=null)
{
    if(parser.getCurrentToken()!= JSONToken.END_Object)
    {

        keyField = parser.getCurrentName();
        ValueField = Parser.getText();

        If(KeyField =='LastName')
        {
            lname  = ValueField;

        }
    else If(KeyField == 'PhoneNumber')
        {
            PNumber = ValueField;
        }
    else if(KeyField == 'Email')
    {
        EMail = valueField;
    }


    }

}

    contact con = new contact(LastNAme = LName, phone = Pnumber, Email = EMail);

    insert con;

    return 'contact created successfully :-'+' '+ con.id;



}

catch(exception e)
{
    return e.getMessage(); // to sent error message in response 
}

}




}