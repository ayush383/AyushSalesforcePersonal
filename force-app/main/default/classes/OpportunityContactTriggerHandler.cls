public with sharing class OpportunityContactTriggerHandler 
{

/*
  Question From - https://salesforcegeek.in/apex-trigger-scenario-based-interview-questions/

Condition 1. New OpportunityContactRole should not be added if it's Associated Opportunity Stage Nme is 'Closed Won or Closed lost'.
Condition 2. New OpportunityContactRole should not be added if it's associated Opportunity and contact already have OpportunityContactRole(same oppiD and ConId for existing OppConRole).

*/
    Public Static Void RestrictingOppConRoleInsertForClosedOppBeforeInsert(List<OpportunityContactRole> NewOppConRoleList)
        {
            Set<Id> OppIdSet = new Set<ID>();
            Set<Id> ConIdSet = new Set<ID>();
            map<ID,Opportunity> OpportunityIdMap = new Map<Id,Opportunity>();
            Map<OpportunityContactRole,String> ExistingOpportunityContactRole = new map<OpportunityContactRole,String>();
            for(OpportunityContactRole ocr : NewOppConRoleList)
                {
                    if(ocr.OpportunityID != null)
                        {
                            OppIdSet.add(ocr.OpportunityID);
                        }
                    if(ocr.ContactID != null)
                        {
                            ConIdSet.add(ocr.ContactID);
                        }
           for(Opportunity Opp : [Select id, stageName from Opportunity where ID IN :OppIdSet])   // so that we needn not to query opportunity inside for loop to make it bulified code .
                            // to use in condition 1 
                        {
                            OpportunityIdMap.put(opp.id, opp);
                        }
                   
                        

                }
                
            for(OpportunityContactRole ocr1 : [ Select Id, OpportunityId, ContactId, Opportunity.StageName 
                        from OpportunityContactRole where OpportunityId IN :OppIdSet and ContactID  IN :ConIdSet])
                {
                    ExistingOpportunityContactRole.Put(ocr1, ocr1.OpportunityId+'-'+ocr1.ContactId);
                                                            //string bana le rahe taki oppid and contactid ek sath match kr jaye
                }
            
            for(OpportunityContactRole ocr2 : NewOppConRoleList)
                {
                    // condition 1 
                    opportunity opp1 = OpportunityIdMap.get(ocr2.OpportunityId);

                    if(opp1.StageName == 'Closed Won' || opp1.StageName == 'Closed Lost')
                        {
                            ocr2.addError('Opportunity Contact role cannot be added as its related opportunity is already closed ');  
                        }
                    // condition 2
                    String Key  = ocr2.OpportunityId+'-'+ocr2.ContactId;

                    If(ExistingOpportunityContactRole.values().contains(key))
                        {
                            ocr2.addError('Opportunity Contact role cannot be added as itis duplicate ');
                        }

                }
           

        }
}