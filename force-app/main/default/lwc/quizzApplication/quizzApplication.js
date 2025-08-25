import { LightningElement } from 'lwc';

export default class QuizzApplication extends LightningElement 
{

    selected = {}; // for storing amnswers;
    RightAnswer = 0 ; // to store total number of correct answers;
    showResult = false; // to show the result after submitting the quiz;
    MyQuestions = [
        {
            id: "Question1",
            Question: "What is the capital of France?",
            Answers: {
                        A: "Berlin",
                        B: "Madrid",
                        C: "Paris"
                    },        
            CorrectAnswer: "C"
        },
        {
            id: "Question2",
            Question: "What is the largest planet in our solar system?",
            Answers: {
                        A: "Earth",
                        B: "Jupiter",
                        C: "Saturn"
                    },        
            CorrectAnswer: "B"
        },
        {
            id: "Question3",
            Question: "What is the chemical symbol for water?",
            Answers: {
                        A: "H2O",
                        B: "CO2",
                        C: "O2"
                    },        
            CorrectAnswer: "A"
        },
        {
            id: "Question4",
            Question: "What is the capital of Japan?",
            Answers: {
                        A: "Tokyo",
                        B: "Seoul",
                        C: "Beijing"
                    },        
            CorrectAnswer: "A"
        },
        {
            id: "Question5",
            Question: "What is the largest mammal in the world?",
            Answers: {
                        A: "Elephant",
                        B: "Blue Whale",
                        C: "Giraffe"
                    },        
            CorrectAnswer: "B"
        },
        {
            id: "Question6",
            Question: "What is the capital of Italy?",
            Answers: {
                        A: "Rome",
                        B: "Venice",
                        C: "Naples"
                    },        
            CorrectAnswer: "A"
        }
    ];
    // this is a getter method to check if all questions are answered or not.
    get allNotSelected() 
    {
         return !(Object.keys(this.selected).length === this.MyQuestions.length)
         // getter is a special method that allows us to access the value of a property as if it were a property itself.
        // it is used to create a dynamic property that can be used in the template to apply class dynamically  
    } 
    // to check if all questions are answered correctly .  
    get isScoredFull() 
    {
        return `slds-text-heading_large ${this.MyQuestions.length === this.RightAnswer ? 'slds-text-color_success' : 'slds-text-color_error'}`;
        //this is getter method for class of div to make its css dynamic . getter can be used to return a value based on some condition
        //  and can be used in template to apply class dynamically or for getting value dynamically of any property or method.
    }
    // this is the method to handle the change event of the radio button.
    handleChange(event) 
    {
         // this method is called when the user selects a radio button.
        console.log("Name of the radio button selected is ", event.target.name);
        console.log("Value of the radio button selected is ", event.target.value);
       
        const {name, value}= event.target; // shorthand for const name = event.target.name; const value = event.target.value;
        this.selected = {...this.selected, [name]: value}; // [name] is a computed property name, it allows us to use the value of name as the key in the object.
        //  eg if name = "Question1", then it will create an object with key "Question1" and value as the value of the radio button selected.
    // event.target.name is the name of the radio button group and event.target.value is the value of the radio button selected.
    // we are using event.target.name to identify which question is being answered and event.target.value to get the value of the radio button selected.
    // we are using spread operator to copy the current state of selected object and then adding the new value of the radio button selected.  
                                       
    }
    // this is the method to handle the submit button click event.
    handleSubmit(event) 
    {
        event.preventDefault(); // because this submit button is inside a form and form always refreshes the page on submit by default. so we are prevention that . as we want to see out result onn same page.
        // filter returns new array with all the  items that satisfy the condition provided in the callback function.
        let correct = this.MyQuestions.filter(item =>this.selected[item.id] === item.CorrectAnswer) 
        //this.selected = { "Questiom1" : "c" , "Questiom2" : "b", "Questiom3" : "a"}--selected [item.id] is the value of the radio button selected for each question like "a" , or "b".
        // item.id is the key in the selected object this.selected[item.id] = "a" and item.CorrectAnswer is the value we are checking against filter MyQuestions pr hei to direct we can get value of CorrectAnswer like for "Quiestion1"  - "c".
        // so we are checking if the value of the radio button selected for each question is equal
        this.RightAnswer = correct.length; // length of the array returned by filter is the total number of correct answers.
        console.log("total correct answer is ", this.RightAnswer);
        this.showResult = true; // set showResult to true to show the result after submitting the quiz.
       
       
    }  
    // this is to reset the quiz after submitting the quiz and showing the result. 
    handleReset() 
    {
        this.RightAnswer = 0; // reset the total number of correct answers to 0;
        this.selected = {}; // reset the selected answers to an empty object;
       this.showResult = false;
    }
}