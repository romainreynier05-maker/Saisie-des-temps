public with sharing class PresalesMassApprove {
    /**
     * Approuve en masse les Presales Time Entry Submitted de l'équipe du manager
     * connecté (Consultant dont le manager est l'utilisateur courant).
     * Retourne le nombre d'entrées approuvées.
     */
    @InvocableMethod(label='Approuver les entrées soumises de l\'équipe')
    public static List<Integer> approve() {
        List<Presales_Time_Entry__c> toUpdate = new List<Presales_Time_Entry__c>();
        Datetime now = Datetime.now();
        Id me = UserInfo.getUserId();
        for (Presales_Time_Entry__c entry : [
            SELECT Id, Status__c FROM Presales_Time_Entry__c
            WHERE Status__c = 'Submitted' AND Consultant__r.ManagerId = :me
        ]) {
            entry.Status__c = 'Approved';
            entry.Approved_By__c = me;
            entry.Approval_Date__c = now;
            toUpdate.add(entry);
        }
        if (!toUpdate.isEmpty()) {
            update toUpdate;
        }
        return new List<Integer>{ toUpdate.size() };
    }
}
