##获取攻击对象
advancement revoke @s only props_tiroaw:burn_stick

#刷新冷却时间
execute if score @s attack_cooling matches 1.. run return run scoreboard players set @s attack_cooling 13

scoreboard players set @s attack_cooling 13
data modify storage attack:data UUID set from entity @s UUID
function props_tiroaw:asks/common/attack_detect/search with storage attack:data

attribute @s attack_damage modifier add temp_add 1 add_value
execute if entity @s[nbt={OnGround:1b}] store result storage attack:data damage double 1 run attribute @s attack_damage get
execute unless entity @s[nbt={OnGround:1b}] store result storage attack:data damage double 1.5 run attribute @s attack_damage get
attribute @s attack_damage modifier remove temp_add

function props_tiroaw:effection/additional_damage/fire_damage with storage attack:data
item modify entity @s weapon.mainhand {\
    "function":"set_damage",\
    "damage":-0.09,\
    "add":true\
}

#execute if items entity @s weapon.mainhand minecraft:blaze_rod[custom_data={additional_damage:1},damage=10] run say 1

execute if items entity @s weapon.mainhand minecraft:blaze_rod[custom_data={additional_damage:1},damage=11] run function clues:api/broken_item/broken_replace {\
    name:"冷却的烧火棍",\
    color:"white",\
    desc:[{text:"已然冷却"}],\
    item_model:"manosaba:broken_burn_stick",\
}

