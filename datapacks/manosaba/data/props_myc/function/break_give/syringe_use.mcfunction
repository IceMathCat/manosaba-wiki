#advancement
advancement revoke @s only props_myc:syringe

execute at @s run playsound minecraft:entity.creeper.hurt ambient @s ~ ~ ~ 1 2
execute at @s run playsound minecraft:block.slime_block.place ambient @s ~ ~ ~ 0.4 2

#clue item
function clues:api/broken_item/broken_replace {\
        name:"空的注射器",\
        color:"gray",\
        desc:[{"text":"已经使用过的注射器，无法辨认其中残留的药物",color:"white",italic:false,bold:false}],\
        item_model:"manosaba:syringe",\
    }