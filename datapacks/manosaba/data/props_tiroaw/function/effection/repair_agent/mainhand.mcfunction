execute if entity @s[nbt=!{SelectedItem:{}}] run return run tellraw @s {text:"请将需要修复的物品放在主手",color:"red"}
execute if predicate {\
    "condition": "entity_properties",\
    "entity": "this",\
    "predicate": {\
        "equipment": {\
            "mainhand": {\
                "components": {\
                    "custom_data":"{\"surveyable\":1b}"\
                }\
            }\
        }\
    }\
} run return run tellraw @s {text:"该物品损伤过重/需要特殊道具修复",color:"red"}

execute unless data entity @s SelectedItem.components."minecraft:damage" run return run tellraw @s {text:"该物品无法修复",color:"red"}

item modify entity @s weapon.mainhand {\
    "function":"set_damage",\
    "damage":0.5,\
    "add":true\
}
tellraw @s {text:"修复成功",color:"green"}

return fail