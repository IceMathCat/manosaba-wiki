#sound
playsound entity.item.break ambient @a ~ ~ ~ 1
#clue item
function clues:api/broken_item/broken_replace {\
        name:"折断的练习剑",\
        color:"blue",\
        desc:[{"text":"精美纹理的剑身拦腰折断，看起来是击打致损",color:"white",italic:false,bold:false}],\
        item_model:"manosaba:broken_wooden_sword",\
    }