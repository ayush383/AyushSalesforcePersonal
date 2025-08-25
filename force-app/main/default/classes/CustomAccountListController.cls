public with sharing class CustomAccountListController {
    public ApexPages.StandardSetController setController { get; private set; }
    public List<Account> accounts { get; private set; }

    // Constructor to initialize the StandardSetController with a list of Account records
    public CustomAccountListController() {
        // Query for the records you want to display
        List<Account> accountList = [SELECT Id, Name FROM Account ]; // Querying 10 Accounts for demonstration

        // Initialize the StandardSetController with the list of records
        setController = new ApexPages.StandardSetController(accountList);

        // Set the number of records to be displayed per page
        setController.setPageSize(10); // Displaying 5 records per page

        // Get the records for the current page
        accounts = (List<Account>) setController.getRecords();
    }

    // Method to navigate to the next page of records
    public void nextPage() {
        setController.next();
        accounts = (List<Account>) setController.getRecords();
    }

    // Method to navigate to the previous page of records
    public void previousPage() {
        setController.previous();
        accounts = (List<Account>) setController.getRecords();
    }
}