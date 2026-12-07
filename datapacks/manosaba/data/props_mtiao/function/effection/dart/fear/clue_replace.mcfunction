#替换线索

execute as @a[tag=fear_shooter] run function clues:api/broken_item/broken_replace {\
        name:"袖箭残骸",\
        color:"blue",\
        desc:[{"text":"散架的手弩，带有一丝不详气息",color:"white",italic:false,bold:false}],\
        item_model:"manosaba:dart_clue",\
    }