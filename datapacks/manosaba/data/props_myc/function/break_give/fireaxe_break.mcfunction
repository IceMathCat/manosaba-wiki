#sound
playsound entity.item.break ambient @a ~ ~ ~ 1
#clue item
function clues:api/broken_item/broken_replace {\
        name:"损坏的消防斧",\
        color:"dark_purple",\
        desc:[{"text":"木柄折断，斧身的红漆也难掩其上的厚重血迹",color:"white",italic:false,bold:false}],\
        item_model:"manosaba:broken_fireaxe",\
    }