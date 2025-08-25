@isTest
public with sharing class TestCurrencyConverterClass {
   
@isTest
public static void testCurrencyConvertMethod()
{
                                            //MockHttpResponseGenerator - implements the HttpCalloutMock interface
    test.setMock(httpCalloutMock.class, new MockHttpResponseGenerator());  // detail explanation given below 
                                                                          //test.setMock - static method provided by Salesforce Apex 
                                                                         //  for testing HTTP callouts which takes 2 arguments 
    decimal usdAmt = 1;
    decimal expectedINR = 82.7430207501;
    decimal actualINR = CurrencyConverterClass.ConvertCurrencyToINR(usdAmt);
    System.assertEquals(expectedINR, actualINR);
} 

} //  to run test  - developer console -> test -> new run--> select class and method --> run  test

/* 

Test.setMock: This is a static method provided by Salesforce Apex for testing HTTP callouts. 
It allows you to set a mock implementation for HTTP callouts during testing.

(HttpCalloutMock.class, new MockHttpResponseGenerator()): This part of the code specifies the mock implementation to be used. Let's break it down further:

HttpCalloutMock.class: This is the first argument to Test.setMock method, specifying the type of mock 
class to use. In this case, it's HttpCalloutMock, which is a special class provided by Salesforce for 
mocking HTTP callouts.

new MockHttpResponseGenerator(): This is the second argument to Test.setMock method, 
where we instantiate an instance of a class that implements the HttpCalloutMock interface. 
This class is responsible for generating mock HTTP responses. 
In this example, MockHttpResponseGenerator is the name of the mock response generator class.



*/