import { LightningElement } from 'lwc';

const ITEMS = [
    { name: 'Widget', threshold: 5 }, 
    { name: 'Gadget', threshold: 10 }, 
    { name: 'Doohickey', threshold: 3 }, 
    { name: 'Sprocket', threshold: 6 } 
];

const RESTOCK_BUFFER = 5;

export default class Challenge extends LightningElement {
    quantities = [8, 10, 1, 7];

    get rows() {
        // TODO: Give a row whose quantity has reached its threshold the class 'row low'
        return ITEMS.map((item, index) => ({
            name: item.name,
            threshold: item.threshold,
            quantity: this.quantities[index],
            cssClass: this.quantities[index] <= item.threshold  ? 'row low' : 'row'
        }));
    }

    get alertLabel() {
        // TODO: Count the low rows and report them, minding the singular wording
        //ie 2 items low , 1 item low or All Stocked 
        let alertLabel = 'All stocked'; 

        //count using reduce funtion 
        const countLowItems = ITEMS.reduce((count, item, index) => {
            return this.quantities[index] <= item.threshold ? count+1 : count;
            }, 0);

        if(countLowItems === 0){ alertLabel = 'All stocked'; }
        if(countLowItems === 1){ alertLabel = '1 item low'; }
        if(countLowItems > 1){ alertLabel =  countLowItems+' items low'; }

        return alertLabel;
    }

    handleQuantity(event) {
        // TODO: Store the typed quantity for the row that raised the event
        const raisedRowName = event.target.dataset.name; 
        const raisedRowNumber = parseInt(event.target.value, 10); 
        //get index 
        const raisedRowNameIndex = ITEMS.findIndex(item => item.name === raisedRowName);
        this.quantities = this.quantities.map((q, i) => (i === raisedRowNameIndex ? raisedRowNumber : q));
    }

    handleRestock() {
        // TODO: Lift every low quantity to its threshold plus RESTOCK_BUFFER
        this.quantities = this.quantities.map((q, i) => (q <= ITEMS[i]?.threshold ? ITEMS[i]?.threshold+RESTOCK_BUFFER : q));
    }
}

