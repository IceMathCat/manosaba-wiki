#sound
playsound entity.item.break ambient @a ~ ~ ~ 1
#clue item
function clues:api/broken_item/broken_replace {\
        name:"折断的画笔",\
        color:"green",\
        desc:[{"text":"它再也不能用来画画了...",color:"white",italic:false,bold:false}],\
        item_model:"manosaba:broken_highlighter",\
    }