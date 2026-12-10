import { LightningElement, api } from 'lwc';
import { CloseActionScreenEvent } from 'lightning/actions';

/**
 * Bouton « Nouveau » des Presales Time Entry : lance le flow de saisie FL08
 * (Save as draft / Save and submit).
 */
export default class PresalesNewEntry extends LightningElement {
    @api recordId;
    @api objectApiName;

    handleStatusChange(event) {
        if (event.detail.status === 'FINISHED' || event.detail.status === 'FINISHED_SCREEN') {
            this.dispatchEvent(new CloseActionScreenEvent());
        }
    }
}
