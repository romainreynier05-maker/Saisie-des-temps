public with sharing class PresalesMassApprove {
    @InvocableMethod(label='Approuver des time entries' description='Passe en Approved les Presales Time Entry Submitted sélectionnées')
    public static List<Integer> approve(List<String> recordIdsTexts) {
        Set<Id> ids = new Set<Id>();
        for (String text : recordIdsTexts) {
            if (String.isBlank(text)) continue;
            for (String part : text.split(',')) {
                String trimmed = part.trim();
                if (trimmed.length() == 0) continue;
                try {
                    ids.add(Id.valueOf(trimmed));
                } catch (Exception e) {
                    // identifiant invalide : ignoré
                }
            }
        }
        List<Presales_Time_Entry__c> toUpdate = new List<Presales_Time_Entry__c>();
        for (Presales_Time_Entry__c entry : [
            SELECT Id, Status__c FROM Presales_Time_Entry__c
            WHERE Id IN :ids AND Status__c = 'Submitted'
        ]) {
            entry.Status__c = 'Approved';
            toUpdate.add(entry);
        }
        if (!toUpdate.isEmpty()) {
            update toUpdate;
        }
        return new List<Integer>{ toUpdate.size() };
    }
}
