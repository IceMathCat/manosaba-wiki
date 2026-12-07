#sound
playsound entity.turtle.egg_break ambient @a ~ ~ ~ 1 2
#clue item
function clues:api/broken_item/broken_replace {\
        name:"折断的树枝",\
        color:"green",\
        desc:[{"text":"一根折断的树枝，上面有明显的击打痕迹...",color:"white",italic:false,bold:false}],\
        item_model:"manosaba:broken_branch",\
    }