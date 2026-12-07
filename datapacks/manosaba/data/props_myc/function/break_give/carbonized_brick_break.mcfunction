#sound
playsound block.stone.break ambient @a ~ ~ ~ 1 0.8
#clue item
function clues:api/broken_item/broken_replace {\
        name:"碎裂的覆碳砖",\
        color:"blue",\
        desc:[{"text":"砖体有裂痕，血迹，明显击打痕迹",color:"white",italic:false,bold:false}],\
        item_model:"manosaba:bloody_brick",\
    }