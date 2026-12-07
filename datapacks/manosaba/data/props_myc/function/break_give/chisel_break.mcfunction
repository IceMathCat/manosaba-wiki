#sound
playsound entity.item.break ambient @a ~ ~ ~ 1
#clue item
function clues:api/broken_item/broken_replace {\
        name:"损坏的凿刻刀",\
        color:"green",\
        desc:[{"text":"金属刀头损刃，刃身有血迹。",color:"gray",italic:false,bold:false}],\
        item_model:"manosaba:broken_chisel",\
    }