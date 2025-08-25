import { LightningElement,track } from 'lwc';

export default class FirstComponent extends LightningElement {

        fullname = "Kumar Ayush";
        title = "Salesforce Developer";
        
        objtest = {
                        name : "sunny",
                        age : 22,
                        email : "kr.ayush383ssnl@gmail.com",
                        rollNumber : 123456
                    }



// ___________two way data binding example    _____________

handleNameChange(event)                          // This function is called when the input field's value changes  coming from the input field.(frontend) which is not by default.
{                                               // now fullName value will change same as the value entered in the input field.
    this.fullname = event.target.value;            
                                                     // 'event' is the object representing the event that was fired from html change.
                                                    // 'event.target' is the element that triggered the event (e.g., an input field)
                                                    // 'event.target.value' is the new value entered in the input field       
                                                
}

//______________ Making property reactive ______________________________________________

//__________ Track property example__________________________



@track  address =  {                     // @track property is used to make the property reactive.
    street : "5th creoss",
    city : "Bangalore",
    state : "Karnataka",
    country : "India",
    pinCode : 560001,
    landmark : "near MG road"
}
// @track property - it is used to make the property reactive.
handlecityChange(event)
{
    this.address.city = event.target.value;
}




// Another Example to see  use of target.value.name
handlefieldChange(event)
{
const field = event.target.name; // this will give the name of the input field which is changed.

if(field === 'Country')
    {
        this.address.country = event.target.value; // this will update the country property of address object with the value entered in the input field.
       // window.alert('Field Name is '+ field);
    }
else if(event.target.name === 'ZipCode')  // same as if(field === 'ZipCode')
    {
        this.address.pinCode = event.target.value; // this will update the pinCode property of address object with the value entered in the input field.
       // window.alert('Field Name is '+field);
    }

}






//______________________________________________________________

// ___________create shallow using spread oprator copy alternative of @track property to make the property reactive._____________

// using shallow copy alternative of @track property to make the property reactive.just a alternative banki sab same hi hei 
handleStateChange(event)
{
    this.address = {...this.address, "state" : event.target.value};
    //new address ......old address with same properties till here even state value is also same as old. "state" : event.target.value will update the state value with new value.
    // this.address refers to the current address object.
    // {...this.address} creates a shallow copy of the address object.
    // "state" : event.target.value updates the state property of the copied object from old object and replace it with new value of event.target.value.

}

// ___________________________ Getter method in LWC ___________________________
// getter method defination - binds the property(variables) to the template and updates the value of the property when the value of the property changes in js file .
// prefix the method with get keyword and use camel case to define the method name. camel case - helloWorld , helloWorldMethod etc.
// getter method is used to return the value of the property based on the logic defined in the method.

// example 1 - getter method to return the firts user from the list of users
user = ["john","doe","shane","watson"];

get firstuser()
{
    return this.user[0]; // returns the first user from the list of users
}

// firstuser = this.user[0]; // this will not work as it is not reactive.i.e it will not update the value of firstuser when the value of user changes.only one time value will be assigned to firstuser.

// example 2 - getter method for expression binding

num1 = 10;
num2 = 20;

get multiply()
{
    return this.num1 * this.num2; // returns the product of num1 and num2

}

// ___________________________Directives ___________________________
// always comes template tag in html file. it is special html attributes.

// Conditional Rendering - if:true and if:false directives

//_____________________ conditional rendering ___________________________
//1 . if:true 
//2.  if:false

// if:true directive - use this directive to render DOM elements(tags) in a template if express is true .it is used to conditionally render the element based on the value of the if:true = {expression}.`
// DOM element - Document Object Model element. it is the representation of the html elements in the browser.eg - div, span, input etc.

// example 1 : 
isvisible = false; // this property is used to show or hide the element based on the value of this property.
// by default since isvisible is false, so isfalse directive is active.

Clickmeforiftrueaction()
{
    this.isvisible = true; // this will show the element as isvisible is true now.
    //  this.isvisible = !this.isvisible; // this will toggle the value of isvisible property.
                                // like if isvisible is true then it will make it false and vice versa.
}

//example 2 : using getters with if:true directive
name;
hellohandler(event) // this function is called when the input field's value changes and event comes from the input field.
{
    this.name = event.target.value; // this will update the value of name property with the value entered in the input field.
}

get hellomethod()  // this getter method is used to return true or false based on the value of name property.
{
    return this.name === "hello" || this.name === "Hello"; // if the value of name property is "hello" or  "Hello" then it will return true else false.
}

// falsy value example - 0, null, undefined, NaN, false, "" these will always return false.

// ___________________________ Template Looping  ___________________________
 
 //1 way - using for:each directive to iterate over the list of cars and display them in the list.
Cars = ["BMW","Audi","Mercedes","Volvo"];

// for Template looping using for:each on array of object i have used below ceolist array of object.


// 2 way - using iterator variable to get the index of the current element in the list.

ceolist = 
            [
                    {
                        id:1,
                        company : "Google",
                        name : "Sundar Pichai",
                    },
                    {
                        id:2,
                        company : "Microsoft",
                        name : "Satya Nadella",
                    },
                    {
                        id:3,
                        company : "Facebook",
                        name : "Mark Zuckerberg",
                    },
                    {
                        id:4,
                        company : "Apple",
                        name : "Tim Cook",
                    }

            ]







// ___________________________ ___________________________

// ___________________________ ___________________________

// ___________________________ ___________________________

// ___________________________ ___________________________

// ___________________________ ___________________________














// ___________________________ ___________________________









}  // end of class