trigger AccountTrigger on Account (before delete, before insert) {
    if(Trigger.isBefore && Trigger.isDelete){ 
     //Scenarios 1
    AccountTriggerHandler.preventDeletingAccountBasedOnIndustry(Trigger.old);
    //Scnario : 10
    AccountTriggerHandler.preventAccDeletionWithOpenOppStage(Trigger.old);
      }
      //Scenario : 2
    if(Trigger.isBefore && Trigger.isInsert){
    AccountTriggerHandler.setRatingForAccount(Trigger.new);
      }
}
