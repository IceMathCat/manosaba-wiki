function props_skadi:give/common/blue/red_phosphorus

playsound minecraft:block.beehive.shear player @s ~ ~ ~ 1 1
advancement revoke @s only props_skadi:empty_matchbox


function clues:api/broken_item/broken_summon {\
        name:"碎纸屑",\
        color:"green",\
        desc:[{"text":"能勉强从纸屑上看到“火柴盒”的字样，应该是撕碎的火柴盒",color:"gray",italic:false,bold:false}],\
        item_model:"minecraft:paper",\
    }