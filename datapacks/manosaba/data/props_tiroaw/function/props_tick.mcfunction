
execute as @a[tag=murder,scores={ready=1,dead=0}] at @s run function props_tiroaw:effection/umbrella/cry

execute as @a[scores={rebrith=1..,ready=1,dead=0}] run function props_tiroaw:effection/dandelion/rebrith

scoreboard players remove @a[scores={attack_cooling=1..}] attack_cooling 1
execute as @a[tag=!using_monitor,scores={ready=1,dead=0,attack_cooling=0}] if items entity @s weapon.* minecraft:beacon[minecraft:item_model="manosaba:katana"] at @s run function props_tiroaw:effection/activatied_katana/activatied_katana

#execute as @e[type=armor_stand,tag=defence] run say 1
#execute as @e[type=armor_stand,tag=defence] at @s as @e[type=arrow,distance=..2] run say 1
execute as @e[type=armor_stand,tag=defence] at @s as @e[type=arrow,distance=..2] run data modify entity @s PierceLevel set value 0