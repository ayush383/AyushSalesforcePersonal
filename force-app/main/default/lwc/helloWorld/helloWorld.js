import { LightningElement, track } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

export default class HelloWorld extends LightningElement {



    //to receive first name and last name as input and display it . use of track operator
@track fullName = {

    firstName : '',
    lastName : ''
}

handleChange(event){

    const field = event.target.name;
    
    if(field == 'firstName'){
        this.fullName.firstName = event.target.value;

    }
else if (field == 'lastName') {
    
    this.fullName.lastName = event.target.value;
} 

}














Name = "zero to hero"
title = "aura"

changeHandler(event){

    this.title = event.target.value

}

@track Address={

    street:'krishna Vihar',
    city :'Bhagalpur',
    State :'Bihar'


}


TrackHandler(event){

    this.Address.city = event.target.value              // using track property

    //or

   // this.Address = {...this.Address,city:event.target.value}  // by creating sallow copy using ...Spreadoperator and asigning new city value 

}

// to get name of state in input field and display it in same card on click of  button

@track inputValue = '';
    @track displayedValue = '';

    handleInputChange(event) {
        this.inputValue = event.target.value;
    }

    displayValue() {
        this.displayedValue = this.inputValue;
        this.handleButtonClick(this.inputValue)
    }

    handleButtonClick(valueFromInput) {
        const event = new ShowToastEvent({
            title: valueFromInput,
            message: 'Toast message displayed successfully',
            variant: 'success'
        });
        this.dispatchEvent(event);
    }


}