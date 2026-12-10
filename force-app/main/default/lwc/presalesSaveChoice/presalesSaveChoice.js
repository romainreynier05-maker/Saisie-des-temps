import { LightningElement, api } from 'lwc';
import { FlowAttributeChangeEvent, FlowNavigationNextEvent } from 'lightning/flowSupport';

/**
 * Deux boutons d'enregistrement dans un seul écran de flow.
 * Renvoie "Save" (brouillon) ou "SaveAndSubmit" au flow, puis passe à l'étape suivante.
 */
export default class PresalesSaveChoice extends LightningElement {
    @api value;

    handleSaveDraft() {
        this.choose('Save');
    }

    handleSaveAndSubmit() {
        this.choose('SaveAndSubmit');
    }

    choose(mode) {
        this.value = mode;
        this.dispatchEvent(new FlowAttributeChangeEvent('value', mode));
        this.dispatchEvent(new FlowNavigationNextEvent());
    }
}
