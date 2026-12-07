#检测自调用

#检测落地
execute as @e[type=armor_stand,tag=gungnir_carrier] at @s if entity @s[nbt={OnGround:1b}] run function props_songbing:effection/gungnir/on_landing
#自调用
execute if entity @e[type=armor_stand,tag=gungnir_carrier] run schedule function props_songbing:effection/gungnir/onground 1t