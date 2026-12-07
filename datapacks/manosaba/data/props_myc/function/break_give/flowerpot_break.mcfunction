#sound
playsound block.glass.break ambient @a ~ ~ ~ 1 0.4
#clue item
execute as @s at @s positioned ~ ~0.5 ~ run function clues:api/broken_item/broken_summon {\
        name:"打碎的花盆",\
        color:"gray",\
        desc:[{"text":"一摞花盆的碎片，看起来曾经受到过巨大的冲击以致碎裂",color:"white",italic:false,bold:false}],\
        item_model:"manosaba:broken_flowerpot",\
    }