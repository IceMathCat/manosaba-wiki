execute if entity @s[nbt=!{equipment:{offhand:{}}}] run return run tellraw @s {text:"请将需要修复的物品放在副手",color:"red"}
execute if predicate {\
    "condition": "entity_properties",\
    "entity": "this",\
    "predicate": {\
        "equipment": {\
            "offhand": {\
                "components": {\
                    "custom_data":"{\"surveyable\":1b}"\
                }\
            }\
        }\
    }\
} run return run tellraw @s {text:"该物品损伤过重/需要特殊道具修复",color:"red"}

execute unless data entity @s equipment.offhand.components."minecraft:damage" run return run tellraw @s {text:"该物品无法修复",color:"red"}

item modify entity @s weapon.offhand {\
    "function":"set_damage",\
    "damage":0.5,\
    "add":true\
}
tellraw @s {text:"修复成功",color:"green"}

return fail