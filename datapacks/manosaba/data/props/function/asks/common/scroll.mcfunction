advancement revoke @s only props:scroll

execute unless predicate {\
    condition:"entity_properties",entity:"this",\
    "predicate":{\
        "equipment":{\
            "mainhand":{\
                "items":"minecraft:sugar",\
                "components":{"item_model":"manosaba:scroll"}\
            }\
        }\
    }\
} run return run function props:effection/common/scroll/scroll_use_check

scoreboard players set @s ScrollTimer 2

execute if predicate {\
    condition:"entity_properties",entity:"this",\
    "predicate":{\
        "equipment":{"offhand":{"items":air}}\
    }\
} run return run tellraw @s {"text":"\n你打算将什么物品投入绘卷？",italic:true,bold:true,color:aqua}

effect give @s minecraft:speed 6 1 true
item replace entity @s weapon.offhand with minecraft:air
execute at @s run playsound minecraft:block.pointed_dripstone.drip_water_into_cauldron master @a ~ ~ ~
tellraw @s [\
    {text:"\n物品沉入绘卷之中……",italic:true,bold:true,color:aqua},\
    {text:"\n她回应了你的愿望，愿你逃离死亡的结局",italic:true,bold:true,color:aqua}\
]
