trigger ContactTrigger on Contact (before insert, after insert, after update, after delete, after undelete) {
    if(Trigger.isBefore && Trigger.isInsert){
        //Scenario 3
     ContactTriggerHandler.preventDuplication(Trigger.new);
         //Scenario 4
     ContactTriggerHandler.updateDesOnConCreation(Trigger.new);
    }
    
    
     //Scenario 5
    if(Trigger.isAfter && Trigger.isInsert){
       ContactTriggerHandler.updateDesOnAccountWhenConCreated(Trigger.new); 
    }
    
     //Scenario 9
   if (Trigger.isAfter) {
        ContactTriggerHandler.countContacts(Trigger.new, Trigger.old);
    }
    
    
    //Scenario 8
    if (Trigger.isAfter && Trigger.isUpdate) {
        ContactTriggerHandler.updateAccountPhone(Trigger.new, Trigger.oldMap);
    }
  }
