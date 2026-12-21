trigger OpportunityTrigger on Opportunity (before update, after update) {
     // Scenario 6
          if(Trigger.isBefore && Trigger.isUpdate){
    OpportunityTriggerHandler.stopStageChageClosedWon(Trigger.new,Trigger.oldMap);
    }
    
    //Scenario 7
    if(trigger.isAfter && trigger.isUpdate){
      OpportunityTriggerHandler.OpportunityStageChangeCreatetTask(Trigger.new, Trigger.oldMap);
    }
}
