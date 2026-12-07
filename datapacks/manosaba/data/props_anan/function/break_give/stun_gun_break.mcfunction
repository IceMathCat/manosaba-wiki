#sound
playsound minecraft:entity.item.break ambient @a ~ ~ ~ 1 0.8
#clue item
function clues:api/broken_item/broken_replace {\
        name:"损坏的审判之铳",\
        color:"dark_gray",\
        desc:[{"text":"电磁驱动机簧已烧毁，需要回充才能重新激活",color:"white",italic:false,bold:false}],\
        item_model:"manosaba:stun_gun_broken",\
    }