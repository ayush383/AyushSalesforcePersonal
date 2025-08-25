import { LightningElement ,wire ,track } from 'lwc';
import getFaculityDetails from '@salesforce/apex/ImperativeMethodFaculityController.getFaculityDetails';

// const columns = [
//     {label:'Record ID',fieldName:'Id'},
//     {label:'Teacher Name',fieldName:'Name'}
    
// ];
// ImperativeMethod is used when we want to control when the data is fetched from the server.
// In this case, we are using imperative method to fetch the data from the server when the component is inserted into the DOM using connectedCallback() lifecycle hook.
export default class ImperativeMethodFaculityList extends LightningElement {

    @track columns = [
    {label:'Record ID',fieldName:'Id'},   // Both approch is correct either through const colums approch or directly defining in @track columns.
    {label:'Teacher Name',fieldName:'Name'}
    
];
    @track faculities = [];
    

    connectedCallback(){        //  Not using Button to call the method, instead using connectedCallback() lifecycle hook. This method is called when the component is inserted into the DOM.
                                // connectedCallback(): This is a lifecycle hook in LWC that is called when the component is inserted into the DOM.                     

        getFaculityDetails()   //It's an imperative method, meaning it's called directly in the JavaScript code and not decorated with @wire.
        .then((result) =>{       // This is a promise chain. After getFacultyList() is called, it returns a promise. Once that promise is resolved (i.e., the data is successfully fetched from the server), the function inside .then() is executed. In this case, it assigns the fetched data to the facultyData
            this.faculities = result;
        })
        .catch((error) =>{       //This is the error handler for the promise chain. If there's any error during the execution of the promise (e.g., network error, server error), it's caught here. The error message is logged to the console using console.error()
            console.error('error occured ',error);
        })

        //  or

        // getFaculityDetails()
        // .then(function(result){          // This is the then() method of the promise. It takes a function as an argument which will be called when the promise is resolved, meaning when the asynchronous operation (likely a server request) is successful.
        //   this.faculities = result                               //result represents the data returned from the successful asynchronous operation. 
       //      })
        

        
        // .catch(function(error){      // This is the catch() method of the promise. It takes a function as an argument which will be called when the promise is rejected, meaning when an error occurs during the asynchronous operation
                                       //Inside this function, error represents the error object that contains information about the error that occurred.
        //     console.error('error occured',error);  

        // });
       
     
}
}

/*

connectedCallback(): function is useful for performing actions that need to be done after 
                    the component is rendered and connected to the DOM. This could include initializing data, fetching resources, 
                    or setting up event listeners.

 promise : it is a JavaScript object representing the eventual completion or failure of an asynchronous operation. 
           Promises are commonly used in LWC to handle asynchronous operations such as making HTTP requests, fetching data from a database, or executing time-consuming tasks.








.then(result => { ... }): This is a promise chain. After getFacultyList() is called,
                         it returns a promise. Once that promise is resolved (i.e., 
                        the data is successfully fetched from the server), the function inside .then() is executed. In this case, it assigns the fetched data to the facultyData property of the component (this.facultyData = result;).

.catch(error => { ... }): This is the error handler for the promise chain. 
                          If there's any error during the execution of the promise (e.g., network error, 
                         server error), it's caught here. The error message is logged to the console using console.error(), which helps in debugging and identifying issues.


.then(function(result) { ... }): This is the then() method of the promise. 
                              It takes a function as an argument which will be called when 
                              the promise is resolved, meaning when the asynchronous operation 
                              (likely a server request) is successful. Inside this function, 
                              result represents the data returned from the successful asynchronous operation. 
                              In this case, the function assigns the result to 
                              the faculties property of the component or context.

.catch(function(error) { ... }): This is the catch() method of the promise. 
                           It takes a function as an argument which will be called when the promise is rejected, 
                           meaning when an error occurs during the asynchronous operation. 
                           Inside this function, error represents the error object that contains information about the error that occurred. 
                           In this case, the function logs the error message to the console using console.error().













*/