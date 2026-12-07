execute at @n[type=armor_stand,tag=dandelion] run summon item ~ ~0.5 ~ {\
    Item:{\
        id:"minecraft:oxeye_daisy",\
        components:{\
            item_model:"manosaba:sparse_dandelion",\
            custom_name:{\
                text:"稀疏的蒲公英",\
                color:"gold",\
                bold:true,italic:false\
            },\
            lore:[\
                {text:""},\
                {text:"一朵稀疏的蒲公英，吹动它也许会有奇迹发生",color:white,bold:false,italic:true},\
                "",\
                {text:"From up here,we must not look like human anymore",color:gray,bold:false,italic:true},\
                {text:"magical props",color:"red",bold:true,italic:true}\
            ],\
            consumable:{\
                animation:"toot_horn",\
                has_consume_particles:false,\
                consume_seconds:0.3,\
                sound:{\
                    sound_id:"minecraft:entity.wind_charge.wind_burst",\
                    range:4,\
                }\
            },\
            max_stack_size:1,\
            custom_data:{\
                blow:1\
            }\
        }\
    },\
    Age:4200,\
}
kill @n[type=armor_stand,tag=dandelion]

data modify storage game:logs msg set value {"text":"蒲公英已生成","bold":true,"color":"yellow"}
function manosaba:game/logs/log_record with storage game:logs
