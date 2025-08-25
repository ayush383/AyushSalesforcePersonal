import { LightningElement, track } from 'lwc';
import insertContacts from '@salesforce/apex/ContactCSVUploader.insertContacts';

export default class ContactLoadImportFileUploader extends LightningElement {
    @track message;
    @track messageClass;

    // Manually open file selector
    openFileSelector() {
        this.template.querySelector('.hiddenFileInput').click(); // Manually trigger file input click
    }

    // Handle manual file selection
    handleFileChange(event) {
        const file = event.target.files[0];             //.files → a built-in property of <input type="file">, which is a FileList (an array-like object)               
        if (file) {                                     //containing all the files the user selected).[0] → gets the first file in case multiple files were selected.
            this.processFile(file);                     //  if (file) -> This checks that a file was actually selected.
        }
    }

    // Handle Salesforce file upload finished (not used heavily here, but kept for reference)
    handleUploadFinished(event) {                      // In Lightning Web Components, custom events often put their data inside the detail property.
        const uploadedFiles = event.detail.files;       // uploadedFiles --> is an array which contains files that are uploaded and  detail holds information about the uploaded files.

        if (uploadedFiles.length > 0) {
            this.showMessage('File uploaded successfully. Processing...', 'slds-text-color_success');
        }
    }

    // Read file and process
    processFile(file) {
        if (file.type !== 'text/csv') {
            this.showMessage('Please upload a valid CSV file.', 'slds-text-color_error');
            return;
        }

        const reader = new FileReader();    //FileReader is a built-in JavaScript API that allows web apps to read file contents from the user’s computer.It works asynchronously (because reading files can take time).
        reader.onload = () => {             //reader.onload = function() { -- reader.onload -->  an JAVASCRIPT event handler that fires when the file has finished loading.
            const csvContent = reader.result;  // reader.result → contains the file’s contents as a string. EG --> FirstName,LastName,Email
             this.parseCSVAndSend(csvContent); // parseCSVAndSend(csvContent); another method of this class .        John,Doe,john.doe@example.com
            };                                                                                                   //  Jane,Smith,jane.smith@example.com
            reader.readAsText(file);            // Tells the FileReader to read the uploaded file’s contents as plain text. This is perfect for CSVs (which are text-based).
    }
                                   // csv data -- > FirstName,LastName,Email
                                   //               John,Doe,john@example.com
                                   //               Jane,Smith,jane@example.com
    // Parse CSV to JSON
    parseCSVAndSend(csv) {
        const rows = csv.split('\n');  //Splits the CSV text into an array of lines. eg --> [ "FirstName,LastName,Email", "John,Doe,john.doe@example.com", "Jane,Smith,jane.smith@example.com"] 
        const headers = rows[0].split(',').map(h => h.trim());  // Takes the first row(header only) → "FirstName,LastName,Email".-->split takes string and split it into array of string EG --> String → "FirstName,LastName,Email" Array of strings → ["FirstName", "LastName", "Email"]
                                                                //map--> iterate through each element(h) in our case and remove extra spacefrom each element and return again  as array only.

            // Till here  
            // rows is an array of strings, where each element is one line from the CSV. "John,Doe,john.doe@example.com" one element
            // const Row = [ "FirstName,LastName,Email", "John,Doe,john.doe@example.com", "Jane,Smith,jane.smith@example.com"]
            // const Headers = [ "FirstName", "LastName", "Email"]
            // now we will work on values i.e --> row[1] 2nd row --> ["John,Doe,john.doe@example.com", "Jane,Smith,jane.smith@example.com"] 
        
        let contacts = [];                // Prepare array for contacts(contactObj)                      
        for (let i = 1; i < rows.length; i++) {
            if (!rows[i].trim()) continue;              // "John,Doe,john.doe@example.com".trim if "John,Doe,  ,john.doe@example.com" --> "John,Doe,john.doe@example.com"(revoving emplty space if any  maybe from empty cell)
            const values = rows[i].split(',').map(v => v.trim()); //spliting John,Doe,john.doe@example.com into  --> ["John", "Doe", "john.doe@example.com"]
            let contactObj = {};  // empty object to hold contact data
            headers.forEach((h, index) => {     // h → the current header (e.g., "FirstName", "LastName", "Email"). --> index → the position of that header (0, 1, 2).
                contactObj[h] = values[index];  //contactObj["FirstName"] = "John" similarly → contactObj["LastName"] = "Doe"
                                        
                                    /*After the loop, contactObj becomes:
                                        {
                                            FirstName: "John",
                                            LastName: "Doe",
                                            Email: "john@example.com"
                                        }
                                            more explanation down 
                                        */
            
            });
            contacts.push(contactObj);         
                                        /*      [
                                                    { FirstName: "John", LastName: "Doe", Email: "john@example.com" },
                                                    { FirstName: "Jane", LastName: "Smith", Email: "jane@example.com" }
                                                ] */
        }
//  imperative method  to call insertContacts method of ContactLoadImportFileUploader class .
        if (contacts.length > 0) {
            insertContacts({ contactList: contacts }) // call the method with the contact list
                .then(() => {
                    this.showMessage('Contacts uploaded successfully!', 'slds-text-color_success');
                })
                .catch(error => {
                    this.showMessage('Error inserting contacts: ' + error.body.message, 'slds-text-color_error');
                });
        } else {
            this.showMessage('CSV file is empty or invalid format.', 'slds-text-color_error');
        }
    }

    showMessage(msg, styleClass) {
        this.message = msg;
        this.messageClass = 'slds-m-top_medium ' + styleClass;
    }
}
/*

___________________________________________________________________________________________

 contactObj[h] = values[index];  explanation 
can insert (or update) values in an object using bracket notation just like this:
let contactObj = {};
contactObj["FirstName"] = "John"; --> similar to ContactObj.Firstname = "John"; but here since we  want to assign a value to an object property dynamically, you use square bracket notation. but if the property name "FirstName", then it must be in quotes
contactObj["LastName"] = "Doe";
contactObj["Email"] = "john@example.com";

console.log(contactObj);

___________________________________________________________________________________________


if (!rows[i].trim()) continue; explanation

FirstName,LastName,Email
John,Doe,john@example.com

Jane,Smith,jane@example.com

rows = [
  "FirstName,LastName,Email",
  "John,Doe,john@example.com",
  "",   // <-- empty line
  "Jane,Smith,jane@example.com"
];
final o/p --> 

FirstName,LastName,Email
John,Doe,john@example.com
Jane,Smith,jane@example.com

*/