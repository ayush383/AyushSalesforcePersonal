import { LightningElement, wire, track } from 'lwc';
import getAccountDetails from '@salesforce/apex/GetAccountRecordOnButtonClickController.getAccountDetails';
const columns = [
    { label: 'Record Id', fieldName: 'Id' },
    { label: 'Account Name', fieldName: 'Name' }
];
export default class GetAccountRecordOnButtonClick extends LightningElement {

    @track columns = columns;
    @track showTable = false; // Initially set to false to hide the table
    @track accounts = [];

    handleFetchRecords() 
    {
        this.showTable = true;
        getAccountDetails()
            .then((result) => {
                this.accounts = result;
            })
            .catch((error) => {
                console.error('Error fetching account details:', error);
            });
    }

    // Uncomment the following code if you want to use @wire to fetch records automatically
        // This will fetch records automatically when the component loads, without needing a button click.
        // If you want to use this, you can remove the handleFetchRecords method and call
        // getAccountDetails directly in the wired method.
        // @wire(getAccountDetails)
        // wiredAccount({data,error})
        // {
        //   if(data)
        //     {
        //         this.accounts = data;
        //     }
        //     else if(error)
        //     {
        //         console.error('Error fetching account details:', error);
              
        //     }
        //     } 
        RemoveFetchRecords()
        {
            this.showTable = false;
        }  
    }