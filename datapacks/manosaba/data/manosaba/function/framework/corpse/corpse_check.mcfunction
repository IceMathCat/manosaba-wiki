
#sound
execute as @s at @s as @e[type=mannequin,tag=Corpse,distance=..3,scores={discovered=1}] at @s run playsound item.armor.equip_leather ambient @a ~ ~ ~ 1 0.85
execute as @s at @s as @e[type=mannequin,tag=Corpse,distance=..3] at @s run playsound entity.ender_eye.death ambient @a ~ ~ ~ 1 0.7

#尸体
#UUID
data modify storage clue:common UUID set from entity @s UUID
#day
execute store result storage clue:common day int 1.0 run scoreboard players get manosaba:data day
#taskC
execute store result storage clue:common taskC int 1.0 run scoreboard players get manosaba:data taskC

execute as @s at @s as @n[type=mannequin,tag=Corpse,distance=..3] at @s run function manosaba:framework/corpse/corpse_check_macro with entity @s

#过期尸体
execute as @s at @s if entity @n[distance=..3,type=mannequin,tag=Corpse,scores={discovered=0},tag=overdate] run return run function manosaba:framework/corpse/corpse_discovered_overdate

#首次发现
execute if score manosaba:data judging matches 0 as @s at @s if entity @n[type=mannequin,tag=Corpse,distance=..3,scores={discovered=0},tag=!overdate] run scoreboard players enable @s corpse_report
execute if score manosaba:data judging matches 0 as @s at @s if entity @n[type=mannequin,tag=Corpse,distance=..3,scores={discovered=0},tag=!overdate] run return run tellraw @s [\
    {text:"是否上报尸体?",color:yellow},\
    {text:"是",color:green,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger corpse_report set 1"}},\
    {"text":"/",color:white},\
    {text:"否",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger corpse_report set 0"}},\
]

#再次发现
execute if score manosaba:data judging matches 1 as @s at @s if entity @n[type=mannequin,tag=Corpse,distance=..3,scores={discovered=0},tag=!overdate] run function manosaba:framework/corpse/corpse_discovered_again