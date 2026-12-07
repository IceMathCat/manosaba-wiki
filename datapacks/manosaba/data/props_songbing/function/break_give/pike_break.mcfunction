#sound
playsound entity.item.break ambient @a ~ ~ ~ 1
#clue item
function clues:api/broken_item/broken_replace {\
        name:"废弃长枪",\
        color:"blue",\
        desc:[{"text":"枪尖不知道掉到哪去了",color:"white",italic:false,bold:false}],\
        item_model:"manosaba:broken_pike",\
    }