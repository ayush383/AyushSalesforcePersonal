public with sharing class EmployeesTriggerHandler 
{

 /*_________________________________________________________________________________________________________________________________________________________________________________________________________*/

    Public Static Void AfterInsertMaxAndMinSalaryCalculator(list<employee__c> NewEmpList)
        {
            set<id> TechFirmIdSet = new set<id>();
            map<id,Tech_Firm__c> NewTechfirmMap = new map<id,Tech_Firm__c>();

            for(employee__c emp : NewEmpList)
                {
                    if(emp.TechFirmID__c != null)
                        {
                            TechFirmIdSet.add(emp.TechFirmID__c);
                        }
                }

            for(AggregateResult  agr : [select max(Salary__c) maxSalary , min(Salary__c) minSalary, 
                                        TechFirmID__c from employee__c 
                                        where TechFirmID__c in :TechFirmIdSet group by TechFirmID__c])
                {
                    Tech_Firm__c NewTechFirm = new Tech_Firm__c();
                    NewTechFirm.id = (id)agr.get('TechFirmID__c');
                    NewTechFirm.Max_Salary__c = (decimal)agr.get('maxSalary');
                    NewTechFirm.Min_Salary__c = (decimal)agr.get('minSalary');

                    NewTechfirmMap.put(NewTechFirm.id,NewTechFirm);

                }
                    update NewTechfirmMap.values();
        
        } // end of AfterInsertMaxAndMinSalaryCalculator
 /*_________________________________________________________________________________________________________________________________________________________________________________________________________*/

        Public static void AfterUpdateMaxAndMinSalaryCalculator(Map<Id,employee__c> NewEmployeeMap, Map<Id,employee__c> OldEmployeeMap )
            {
                set<id> TechFirmIdSet = new set<id>();
                map<id,Tech_Firm__c> NewTechfirmMap = new map<id,Tech_Firm__c>();

                for(employee__c emp : NewEmployeeMap.values())
                    {
                        TechFirmIdSet.add(emp.TechFirmID__c);
                    }
                for(employee__c emp1 : OldEmployeeMap.values())
                    {
                        TechFirmIdSet.add(emp1.TechFirmID__c);
                    }
                
                for(AggregateResult agr : [Select max(Salary__c) maxSalary , min(Salary__c) minSalary, 
                                            TechFirmID__c from employee__c where TechFirmID__c in :TechFirmIdSet group by TechFirmID__c])
                    {
                        Tech_Firm__c Tfirm = new Tech_Firm__c();
                        Tfirm.id = (id)agr.get('TechFirmID__c');
                        Tfirm.Max_Salary__c = (decimal)agr.get('maxSalary');
                        Tfirm.Min_Salary__c = (decimal)agr.get('minSalary');

                        NewTechfirmMap.put(Tfirm.id,Tfirm);

                    }

                for(employee__c emp2 : NewEmployeeMap.values())
                    {
                        if(NewEmployeeMap.get(emp2.id).TechFirmID__c != OldEmployeeMap.get(emp2.id).TechFirmID__c && NewEmployeeMap.get(emp2.id).TechFirmID__c != Null && OldEmployeeMap.get(emp2.id).TechFirmID__c != Null)
                            {
                                update NewTechfirmMap.values();
                            }
                    else if(NewEmployeeMap.get(emp2.id).TechFirmID__c == Null)
                        {
                            AfterDeleteMaxAndMinSalaryCalculator(OldEmployeeMap.values());
                        }


                    }
                for(employee__c emp3 : OldEmployeeMap.values())
                    {
                        if(oldEmployeeMap.get(emp3.id).TechFirmID__c != Null && NewEmployeeMap.get(emp3.id).TechFirmID__c != Null)
                            {
                                update NewTechfirmMap.values();
                            }
                    else if (oldEmployeeMap.get(emp3.id).TechFirmID__c == Null)
                        {
                            AfterInsertMaxAndMinSalaryCalculator(NewEmployeeMap.values());
                        }

                    }

            }

/*_________________________________________________________________________________________________________________________________________________________________________________________________________*/

/*
Public Static Void AfterUpdateMaxAndMinSalaryCalculator(map<id,employee__c> newEmpMap , map<id,employee__c> oldEmpMap)
    {
        set<id> TechFirmIdSet = new set<id>();
        map<id,Tech_Firm__c> NewTechfirmMap = new map<id,Tech_Firm__c>();

        for(employee__c emp : newEmpMap.values())
            {
                if(emp.TechFirmID__c != null)
                        {
                            TechFirmIdSet.add(emp.TechFirmID__c);
                        }
               if(newEmpMap.get(emp.id).TechFirmID__c == oldEmpMap.get(emp.id).TechFirmID__c && newEmpMap.get(emp.id).TechFirmID__c != null )
                   {
                        for(AggregateResult  agr : [select max(Salary__c) maxSalary , min(Salary__c) minSalary, 
                        TechFirmID__c from employee__c 
                        where TechFirmID__c in :TechFirmIdSet group by TechFirmID__c])
                            {
                                Tech_Firm__c NewTechFirm = new Tech_Firm__c();
                                NewTechFirm.id = (id)agr.get('TechFirmID__c');
                                NewTechFirm.Max_Salary__c = (decimal)agr.get('maxSalary');
                                NewTechFirm.Min_Salary__c = (decimal)agr.get('minSalary');

                                NewTechfirmMap.put(NewTechFirm.id,NewTechFirm);

                           } 
                    }

            } 

       for(employee__c emp2 : oldEmpMap.values())
            {

                if(emp2.TechFirmID__c != null)
                        {
                            TechFirmIdSet.add(emp2.TechFirmID__c);
                        }
                if(oldEmpMap.get(emp2.id).TechFirmID__c != null)
                    {
                        for(AggregateResult  agr : [select max(Salary__c) maxSalary , min(Salary__c) minSalary, 
                        TechFirmID__c from employee__c 
                        where TechFirmID__c in :TechFirmIdSet group by TechFirmID__c])
                            {
                                Tech_Firm__c NewTechFirm = new Tech_Firm__c();
                                NewTechFirm.id = (id)agr.get('TechFirmID__c');
                                NewTechFirm.Max_Salary__c = (decimal)agr.get('maxSalary');
                                NewTechFirm.Min_Salary__c = (decimal)agr.get('minSalary');

                                NewTechfirmMap.put(NewTechFirm.id,NewTechFirm);

                            } 
                    }


            }

            update NewTechfirmMap.values();
    } // end of AfterUpdateMaxAndMinSalaryCalculator

*/
/*_________________________________________________________________________________________________________________________________________________________________________________________________________*/
Public Static Void AfterDeleteMaxAndMinSalaryCalculator(list<employee__c> OldEmpList)

    {
        set<id> TechFirmIdSet = new set<id>();
            map<id,Tech_Firm__c> oldTechfirmMap = new map<id,Tech_Firm__c>();

            for(employee__c emp : OldEmpList)
                {
                    if(emp.TechFirmID__c != null)
                        {
                            TechFirmIdSet.add(emp.TechFirmID__c);
                        }
                }

            for(AggregateResult  agr : [select max(Salary__c) maxSalary , min(Salary__c) minSalary, 
                                        TechFirmID__c from employee__c 
                                        where TechFirmID__c in :TechFirmIdSet group by TechFirmID__c])
                {
                    Tech_Firm__c oldTechFirm = new Tech_Firm__c();
                    oldTechFirm.id = (id)agr.get('TechFirmID__c');
                    oldTechFirm.Max_Salary__c = (decimal)agr.get('maxSalary');
                    oldTechFirm.Min_Salary__c = (decimal)agr.get('minSalary');

                    OldTechfirmMap.put(OldTechFirm.id,OldTechFirm);

                }
                    update OldTechfirmMap.values();

    }


/*_________________________________________________________________________________________________________________________________________________________________________________________________________*/


} // Enc od class