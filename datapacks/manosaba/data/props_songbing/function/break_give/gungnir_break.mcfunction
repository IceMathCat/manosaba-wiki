#sound
playsound entity.item.break ambient @a ~ ~ ~ 1
#clue item
function clues:api/broken_item/broken_replace {\
        name:"废弃长枪",\
        color:"dark_purple",\
        desc:[{"text":"绳子断了，枪尖没了，吸盘也失去了粘性",color:"white",italic:false,bold:false}],\
        item_model:"manosaba:broken_gungnir",\
    }