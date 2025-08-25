import { LightningElement, wire, track } from 'lwc';
import getStudentList from '@salesforce/apex/WireDemoDecoratorClass.getStudentList';

const columns = [
    {label: 'Roll Number', fieldName:'rollno__c'},
    { label: 'Name', fieldName: 'Name' },    // fieldName takes Field api name as a value  -  here name is api name of name field in student obejct
    { label: 'Student ID', fieldName: 'Id' },
    {label:'Student Email',fieldName: 'email__c'}
    
];

export default class StudentList extends LightningElement {
 @track columns = columns;    //1st colum new variale and 2nd column uper wala column hei jo ki yaha pe new variable column ko assign kr rahe jo html file me call kr rahe tabhi @track use kre hei 
                             //columns={columns}: This attribute defines the columns of the datatable. The columns variable is expected to be an array of objects, where each object represents a column in the table. Each column object contains properties like label (the display name of the column), fieldName (the name of the field in the data object), and type (the data type of the column).
 @track students = [];

    @wire(getStudentList)      //@wire(getStudentList) is a decorator provided by the Lightning Web Component framework. It's used for data binding and facilitates the retrieval of data from Apex methods, functions, or external services.
     wiredStudents({ error, data }) {   //wiredStudents({ error, data }) is a method that receives the response from the Apex method specified in @wire. The parameter object { error, data } is automatically populated with the response from the Apex method.
        if (data) {                     // getStudentList is the Apex method that you want to call to fetch the list of students.
            this.students = data;       //error holds any error that occurred during the data retrieval process.
        } else if (error) {             //data contains the actual data returned by the Apex method.
            console.error(error);
        }
    }
}

/*    Here's a breakdown of how it works:

When the component loads, the @wire decorator automatically invokes the getStudentList Apex method to fetch the student list.
Once the data is retrieved, the wiredStudents method is invoked with the response.
Inside wiredStudents, the code checks if data is not null, meaning the data retrieval was successful. If so, it assigns the retrieved data to the component's students property.
If there's an error during data retrieval, it's captured in the error parameter, and the error message is logged to the console.             */