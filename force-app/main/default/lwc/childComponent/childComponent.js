import { LightningElement,api } from 'lwc';

export default class ChildComponent extends LightningElement {

   @api itemName = " "
   

   @api handleChangeValue()
    {
        this.itemName = "Changing Value of Child component variable(itemName) on click of button of parent component"

    }

    ItemNameCustomValue(event)
    {
        this.itemName = " "
    }


}