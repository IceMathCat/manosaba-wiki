#sound
playsound entity.item.break ambient @a ~ ~ ~ 1
#clue item
function clues:api/broken_item/broken_replace {\
        name:"断裂的佩剑",\
        color:"gold",\
        desc:[{"text":"一把折断的佩剑，不知曾经的原主见到此情此景会作何感想呢...",color:"white",italic:false,bold:false}],\
        item_model:"manosaba:broken_foil",\
    }