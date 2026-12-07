#sound
playsound minecraft:block.respawn_anchor.deplete ambient @a ~ ~ ~ 1 2
#clue item
function clues:api/broken_item/broken_replace {\
        name:"电子垃圾",\
        color:"green",\
        desc:[{"text":"一堆碎掉的电子零件，似乎可以拼成一把剑？",color:"white",italic:false,bold:false}],\
        item_model:"manosaba:electronic_garbage",\
    }