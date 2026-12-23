let backpackMeta = ['backpack', 'backpack2', 'backpack3'];
// let phoneMeta = ['phone', 'black_phone', 'yellow_phone', 'red_phone', 'green_phone'];
let clothingItem = ["tshirt_1", "torso_1", "arms", "pants_1", "shoes_1", "mask_1", "bproof_1", "chain_1", "helmet_1", "glasses_1", "watches_1", "bracelets_1", "bags_1"];

export function sendInfoData(item) {
    let iteminfo = item.info || {};
    let returnString = "";
    
    if (item.name.match("bank_card")) {
        let infoData = [
            { label: "Card Number", value: iteminfo.cardNumber || "Unknown" },
            { label: "Owner Name", value: iteminfo.ownerName || "Unknown" },
            { label: "Type", value: iteminfo.cardType || "Unknown" },
        ];
        returnString = infoData;
    } else if (item.name.match("carkey")) {
        let infoData = [
            { label: "Plate", value: iteminfo.carplate || "Unknown" },
        ];
        returnString = infoData;
    } else if (item.name.match("weapon_")) {
        let infoData = [
            { label: "Serial", value: iteminfo.series || "Unknown" },
            { label: "Ammo", value: iteminfo.ammo || "Unknown" },
            { label: 'Quality', value: iteminfo.quality ? iteminfo.quality.toFixed(1) : 0 },
            { label: 'Repair Count', value: iteminfo.repair && iteminfo.maxrepair ? iteminfo.repair + ' / ' + iteminfo.maxrepair : "Unknown" },
        ];
        returnString = infoData;
    } else if (backpackMeta.includes(item.name)) {
        let infoData = [
            { label: "Info", value: iteminfo.series || "Unknown" },
            { label: "Slot", value: iteminfo.slot || "Unknown" },
            { label: "Weight", value: iteminfo.weight || "Unknown" },
        ];
        returnString = infoData;
    } else if (clothingItem.includes(item.name)) {
        let infoData = [
            { label: "Clothing ID", value: iteminfo.skin || "Unknown" },
            { label: "Texture", value: iteminfo.texture || "Unknown" },
        ];
        returnString = infoData;
    }
    return returnString;
}