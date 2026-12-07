#检测自调用

#检测落地
execute as @e[type=armor_stand,tag=sucker_carrier] at @s if entity @s[nbt={OnGround:1b}] run function props_songbing:effection/sucker/on_landing
#自调用
execute if entity @e[type=armor_stand,tag=sucker_carrier] run schedule function props_songbing:effection/sucker/onground 1t