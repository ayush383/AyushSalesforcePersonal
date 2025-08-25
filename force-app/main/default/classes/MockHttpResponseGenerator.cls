@isTest
public with sharing class MockHttpResponseGenerator implements httpCalloutMock {
   
public httpResponse respond(httpRequest req) // respond is prebuilt method of httpCalloutMock interface.
{    //returntype            parameter

    httpResponse res = new httpResponse();
    res.SetStatusCode(200);
    res.setBody('{"data":{"CAD":1.3551601434,"EUR":0.9223101036,"INR":82.7430207501,"USD":1}}'); // sending json in string format.
    
    return res;

}


}