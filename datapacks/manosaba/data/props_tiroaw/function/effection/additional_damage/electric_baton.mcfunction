advancement revoke @s only props_tiroaw:electric_baton

execute store result score @s power_point run data get entity @s SelectedItem.components."minecraft:damage"
execute if score @s power_point matches 6.. run return 0

##获取攻击对象
data modify storage attack:data UUID set from entity @s UUID
function props_tiroaw:asks/common/attack_detect/search with storage attack:data

attribute @s attack_damage modifier add temp_add 1 add_value
execute if entity @s[nbt={OnGround:1b}] store result storage attack:data damage double 1 run attribute @s attack_damage get
execute unless entity @s[nbt={OnGround:1b}] store result storage attack:data damage double 1.5 run attribute @s attack_damage get
attribute @s attack_damage modifier remove temp_add

function props_tiroaw:effection/additional_damage/electric_damage with storage attack:data

##扣除耐久
item modify entity @s weapon.mainhand {\
    "function":"set_damage",\
    "damage":-0.2,\
    "add":true\
}
execute if score @s power_point matches 5.. run tellraw @s {"text":"电量不足，已关闭",color:red}
execute if score @s power_point matches 5.. run function props_tiroaw:regive/unique/electric_baton/off/mainhand_off {"damage":6}