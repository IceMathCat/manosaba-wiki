#13 药 awa
give @s minecraft:sunflower[\
    item_model="manosaba:drug_13",\
    custom_name={\
        text:"13 药",\
        color:"gold",\
        bold:true,italic:false\
    },\
    lore=[\
        {text:""},\
        {text:"传说中可以杀死魔女的药，或许可以沾在武器或食物上",color:white,bold:false,italic:true},\
        "",\
        {text:"魔女使用本药水会导致死亡",color:gray,bold:false,italic:true},\
        {text:"可以与武器食物等在物品栏合成",color:gray,bold:false,italic:true},\
        {text:"medicine",color:red,bold:true,italic:true}\
    ],\
    consumable={\
        animation:drink,\
        has_consume_particles:false,\
        consume_seconds:2,\
        sound:"minecraft:entity.witch.drink"\
    },\
    max_stack_size=1,\
    custom_data={\
        potion:13\
    }\
]
