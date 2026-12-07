give @s minecraft:oxeye_daisy[\
    item_model="manosaba:sparse_dandelion",\
    custom_name={\
        text:"稀疏的蒲公英",\
        color:"gold",\
        bold:true,italic:false\
    },\
    lore=[\
        {text:""},\
        {text:"一朵稀疏的蒲公英，吹动它也许会有奇迹发生",color:white,bold:false,italic:true},\
        "",\
        {text:"From up here,we must not look like human anymore",color:gray,bold:false,italic:true},\
        {text:"magical props",color:"red",bold:true,italic:true}\
    ],\
    consumable={\
        animation:"toot_horn",\
        has_consume_particles:false,\
        consume_seconds:0.3,\
        sound:{\
            sound_id:"minecraft:entity.wind_charge.wind_burst",\
            range:4,\
        }\
    },\
    max_stack_size=1,\
    custom_data={\
        blow:1\
    }\
]