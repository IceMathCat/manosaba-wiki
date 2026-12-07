#sound
playsound entity.item.break ambient @a ~ ~ ~ 1
#clue item
function clues:api/broken_item/broken_replace {\
        name:"损坏的烛台",\
        color:"blue",\
        desc:[{"text":"宅邸中随处可见的老式烛台，有许多击打痕迹，损坏严重...",color:"white",italic:false,bold:false}],\
        item_model:"manosaba:broken_candlestand",\
    }