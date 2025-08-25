public with sharing class AccountWrapperController 
{

    public List<AccountWrapper> accountWrapperList { get; set; }

    // Constructor to initialize the data   
    public AccountWrapperController() 
    {
        accountWrapperList = new List<AccountWrapper>();

        // Fetch account records
        List<Account> accList = [SELECT Id, Name, Type, Industry FROM Account LIMIT 10];

        // Wrap each account in the wrapper class
        for (Account acc : accList) 
        {
            accountWrapperList.add(new AccountWrapper(acc));
        }
    }

    // Method to handle selected records
    public void processSelectedAccounts() 
    {
        List<Account> selectedAccounts = new List<Account>();
        for (AccountWrapper wrapper : accountWrapperList) 
        {
            if (wrapper.isSelected) 
            {
                selectedAccounts.add(wrapper.acc);
            }
        }
        if (!selectedAccounts.isEmpty()) 
        {
            System.debug('Selected Accounts: ' + selectedAccounts);
        } else 
        {
            ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.INFO, 'No accounts selected.'));
        }
    }
}