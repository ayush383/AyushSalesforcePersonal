public class AccountUtility {
    public static void viewAnnualRevenue(){
        List<Account> accountsList = [SELECT Id, Name, AnnualRevenue FROM Account ] ;
         for (Account Acc : accountsList){
            string  acctRev = 'account name : ' +  Acc.Name + 'account’s annual revenue : ' + Acc.AnnualRevenue ; 
            system.debug(acctRev);
        }
    }

}