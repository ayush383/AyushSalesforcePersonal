public class AccountWrapper 
{
    public Account acc { get; set; }
    public Boolean isSelected { get; set; }

    // Constructor to initialize the wrapper
    public AccountWrapper(Account a) 
    {
        this.acc = a;
        this.isSelected = false; // Default value for checkbox
    }
}