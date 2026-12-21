public class AccountTriggerHandler {
     /*
     Scenario 1: Prevent Account Deletion
    Requirement: Write an Apex Trigger to prevent users from deleting an Account if its Industry is Banking. 
    */ 
    public static void preventDeletingAccountBasedOnIndustry(List<Account> accList){
        for(Account acc  : accList){
            if (acc.Industry == 'Banking'){
                acc.addError('You can not delete this account because industry is banking of this account');
            }
        }
    }


    
      /*
    Scenario 2: Automatically Set Account Rating             
   Requirement: When a new Account is created:
                If AnnualRevenue > 1000000, set Rating to Hot.
                Otherwise, set Rating to Cold.
    */ 
    public static void setRatingForAccount(List<Account> accList){
      for(Account acc : accList){
          if(acc.AnnualRevenue > 1000000){
              acc.Rating = 'Hot';
          }else{
              acc.Rating = 'Cold';
          }
      }
    }


    
     /*
     Scenario 10: Prevent Account Deletion With Open Opportunities
     Requirement: Prevent users from deleting an Account if it has any related Opportunities that are not closed.
                  Accounts without open Opportunities should be eligible for deletion.
    */
     public static void preventAccDeletionWithOpenOppStage(List<Account> accList) {
        Set<Id> accId = new Set<Id>();
        for (Account acc : accList) {
            accId.add(acc.Id);
        }
        List<Opportunity> openOpp = [SELECT Id, AccountId, StageName FROM Opportunity WHERE AccountId IN :accId
            AND StageName != 'Closed Won' AND StageName != 'Closed Lost'];

        Set<Id> accIdsWithOpenOpp = new Set<Id>();
        for(Opportunity opp : openOpp) {
            accIdsWithOpenOpp.add(opp.AccountId);
        } 
        for (Account acc : accList) {
            if (accIdsWithOpenOpp.contains(acc.Id)) {
                acc.addError('You can not delete Account because it has open opportunity');
            }
        }
    }
}
