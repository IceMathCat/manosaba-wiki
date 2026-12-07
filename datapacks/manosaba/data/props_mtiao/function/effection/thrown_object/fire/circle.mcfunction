#检测自调用

#检测落地
execute as @e[type=armor_stand,tag=burning_carrier] at @s if entity @s[nbt={OnGround:1b}] run function props_mtiao:effection/thrown_object/fire/on_landing_armor_stand
#自调用
execute if entity @e[type=armor_stand,tag=burning_carrier] run schedule function props_mtiao:effection/thrown_object/fire/circle 1t