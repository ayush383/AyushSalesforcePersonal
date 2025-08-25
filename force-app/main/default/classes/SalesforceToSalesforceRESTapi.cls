@RestResource(URLMapping = '/TargetOrg/*')
Global with sharing class SalesforceToSalesforceRESTapi 
{
    @httpGEt
    Global static list<Account>  ReturnAccountrecord()
        {
            system.debug('inside target org method');
            return [Select Id, Name from Account order by createdDate desc  limit 20 ];
        }

    @HTTPpost
    Global static Account CreateAccountRecord(string AccountName)
        {
            Account acc = new Account();
            acc.Name = AccountName;
            insert acc;
            return acc;
        }



}


/*______________________________________ CallOut from Source Org _____________________________________________________________________________________ 

public class CalloutClassFromSource 
{
    //   Get Callout to get Account record from Target Org 
	@future(callout = true)
    public static void CallingGetMethodOfTargetApi()
    	{	
        	http h = new http();
       		httpRequest request = new httpRequest();

            request.setEndPoint('https://quinnox-d-dev-ed.my.salesforce.com/services/apexrest/TargetOrg'); 
            jab dusre api ko access krte hei tho aise hi krte hei but hum log NameSpace Credential me already mention kr chuke heiand usko authenticate v kr chuke hei is liye  Myinstance url tho wahi use krte hei.
            
            request.setEndPoint('callout:TargetNameCredential/services/apexrest/TargetOrg');  myInstance url ka value  - callout:SourceNameCredential
            request.setHeader('content-type', 'application/json; charset=UtF-8');
            request.setHeader('accept','application/json');
            request.setMethod('GET');
            
            httpResponse response = h.send(request);
           
            system.debug('Response Status code is :' + response.getStatuscode());
            system.debug('Response Status Body is :'+ response.getBody());
    

            String jsonBody =  response.getBody();

            List<Account> AccList = (list<account>) json.deserialize(jsonBody,list<account>.class);
                                                  // using json.deserialize because we  have a specific 
                                                  Apex class (account) that represents the JSON structure.
                                    list<Account>  because this jason contains many accounts 
                        This is correct if json has only one account - Account acc = (Account) JSON.deserialize(jsonBody, Account.class);

             	            {
								"attributes":{"type":"Account","url":"/services/data/v59.0/sobjects/Account/0015g00001cgKImAAM"},
								"Id":"0015g00001cgKImAAM",
                                "Name":"Batch update - batch test"
							}
            
        }


    //   Post Callout to Post  Account Name to Target Org  so that Account Record with send name will be created .
    
    @future(callout = true)
    public static void PostMethodToCreateAccount()
    	{	
        	http h = new http();
       		httpRequest request = new httpRequest();
            request.setEndPoint('callout:TargetNameCredential/services/apexrest/TargetOrg');  myInstance url ka value  - callout:SourceNameCredential
            request.setHeader('content-type', 'application/json; charset=UtF-8');
            request.setHeader('accept','application/json');
            request.setBody('{"AccountName":"Account From Source Org"}')
            request.setMethod('POST');

            
            httpResponse response = h.send(request);
           
            system.debug('Response Status code is :' + response.getStatuscode());
            system.debug('Response Status Body is :'+ response.getBody());

            String jsonBody =  response.getBody();


        }
}



*/