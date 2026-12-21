public class ContactTriggerHandler {
    
     /*
     Scenario 3: Prevent Duplicate Contacts
    Requirement: Prevent creating a Contact if another Contact already exists with the same email address.
                 The trigger should support multiple Contacts being inserted simultaneously.        
    */
    public static void preventDuplication(List<Contact> conList){
    Set<String> emailSet = new Set<String>();

        for(Contact con :conList) {
            if(con.Email != null) {
            emailSet.add(con.Email);
            }
        }
        Set<String> existingEmails = new Set<String>();

        List<Contact> ls = [SELECT Id, Email FROM Contact WHERE Email IN :emailSet];

        for(Contact oldCon : ls) {
            existingEmails.add(oldCon.Email);
        }

        Set<String> seenEmails = new Set<String>();

        for(Contact con : conList) {

            if(con.Email != null) {

                if(existingEmails.contains(con.Email)) {
                    con.addError('Email already exists!');

                }
                else if(seenEmails.contains(con.Email)) {
                    con.addError('Duplicate Email in same batch!');

                }
                else {
                    seenEmails.add(con.Email);
                }
            }
        }
    }


    
    /*
      Scenario 4: Automatically Update Contact Description
     Requirement: Whenever a Contact is created, automatically set its Description to:
                  'New Contact Created' 
    */


    public static void updateDesOnConCreation(List<Contact> conList){
        for(Contact con : conList){
                con.Description = 'New Contact Created';
            }
        }
    
    
          /*
      Scenario 5: Update Account When Contact Is Created
     Requirement: Whenever a Contact is created under an Account, update the Account Description to:   
                  'A new Contact has been added'       
    */ 
     public static void updateDesOnAccountWhenConCreated(List<Contact> conList){
        Set<Id> accId = new Set<Id>();
        for(Contact con : conList){
            if(con.AccountId!=null){
                accId.add(con.AccountId);
            }
            
        }
        List<Account> accList = [SELECT Id, Name, Description FROM Account WHERE Id IN : accId];
        for(Account acc :accList){
            acc.Description = 'New ContacT has been added';
        }
        if(!accList.isEmpty()){
            update accList; 
        }
        List<Account> accList1 = [SELECT Id, Name, Description FROM Account WHERE Id IN : accId];
        for(Account acc :accList){
            acc.Description = 'New ContacT has been updated';
        }
        if(!accList.isEmpty()){
            update accList; 
        }
    }



    
   /*
     Scenario 9: Maintain Contact Count on Account
    Requirement:Create a custom Number field on Account:
                Total_Contacts__c
                Automatically maintain the total number of Contacts associated with each Account.
                The count should update when:
                A Contact is created.
                A Contact is deleted.
                A deleted Contact is restored.
                A Contact is transferred to another Account.          
    */
    public static void countContacts(List<Contact> conList, List<Contact> oldList) {
        Set<Id> accIds = new Set<Id>();
        if ( conList!= null) {
            for (Contact con : conList) {
                if (con.AccountId != null) {
                    accIds.add(con.AccountId);
                }
            }
        }
        if (oldList != null) {
            for (Contact con : oldList) {
                if (con.AccountId != null) {
                    accIds.add(con.AccountId);
            }
            }
        }
        if (!accIds.isEmpty()) {
            List<Account> accList = [
                SELECT Id, Total_Contacts_c__c, (SELECT Id FROM Contacts)FROM Account WHERE Id IN :accIds];

            for (Account acc : accList) {
                acc.Total_Contacts_c__c = acc.Contacts.size();
            }

            update accList;
     }
    }



     
      /*
     Scenario 8: Update Account Phone From Contact
    Requirement: Whenever a Contact's Phone is updated, copy the new Phone number to its related Account.
                 Contact must be associated with an Account.
                 Account Phone should only be updated when Contact Phone changes.
    */ 
    public static void updateAccountPhone(List<Contact> conList, Map<Id, Contact> oldMap) {
    Map<Id, Account> accToUpdateMap = new Map<Id, Account>();

    for (Contact con : conList) {
        Contact oldCon = oldMap.get(con.Id);

            if (con.AccountId != null && con.Phone != oldCon.Phone) {
            Account acc = new Account();
            acc.Id = con.AccountId;
            acc.Phone = con.Phone;
            accToUpdateMap.put(acc.Id, acc);
        }
        }
    if (!accToUpdateMap.isEmpty()) {
        update accToUpdateMap.values();
    }
}
    
}
