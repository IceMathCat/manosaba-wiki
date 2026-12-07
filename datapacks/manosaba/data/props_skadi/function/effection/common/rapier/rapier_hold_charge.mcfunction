execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 30 run title @s times 0 2 10
execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 30 run playsound minecraft:entity.breeze.charge player @s ~ ~ ~ 1 0.7
execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 30 run title @s title ""
execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 30 run title @s subtitle [{"text":"〉","color":"yellow"},{"text":"||||||||||","bold":true,"color":"dark_gray"},{"text":"|||||","bold":true,"color":"red"},{"text":"||||||||||","bold":true,"color":"dark_gray"},{"text":"〈","color":"yellow"}]

execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 29 run playsound minecraft:block.note_block.hat player @s ~ ~ ~ 1 0
execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 29 run title @s title ""
execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 29 run title @s subtitle [{"text":"〉","color":"yellow"},{"text":"|||||||||","bold":true,"color":"dark_gray"},{"text":"|||||","bold":true,"color":"red"},{"text":"|||||||||","bold":true,"color":"dark_gray"},{"text":"〈","color":"yellow"}]

execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 28 run title @s title ""
execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 28 run title @s subtitle [{"text":"〉","color":"yellow"},{"text":"||||||||","bold":true,"color":"dark_gray"},{"text":"|||||","bold":true,"color":"red"},{"text":"||||||||","bold":true,"color":"dark_gray"},{"text":"〈","color":"yellow"}]

execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 27 run title @s title ""
execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 27 run title @s subtitle [{"text":"〉","color":"yellow"},{"text":"|||||||","bold":true,"color":"dark_gray"},{"text":"|||||","bold":true,"color":"red"},{"text":"|||||||","bold":true,"color":"dark_gray"},{"text":"〈","color":"yellow"}]

execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 26 run title @s title ""
execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 26 run title @s subtitle [{"text":"〉","color":"yellow"},{"text":"||||||","bold":true,"color":"dark_gray"},{"text":"|||||","bold":true,"color":"red"},{"text":"||||||","bold":true,"color":"dark_gray"},{"text":"〈","color":"yellow"}]

execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 25 run title @s title ""
execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 25 run title @s subtitle [{"text":"〉","color":"yellow"},{"text":"|||||","bold":true,"color":"dark_gray"},{"text":"|||||","bold":true,"color":"red"},{"text":"|||||","bold":true,"color":"dark_gray"},{"text":"〈","color":"yellow"}]

execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 24 run playsound minecraft:block.note_block.hat player @s ~ ~ ~ 1 1
execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 24 run title @s title ""
execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 24 run title @s subtitle [{"text":"〉","color":"yellow"},{"text":"||||","bold":true,"color":"dark_gray"},{"text":"|||||","bold":true,"color":"red"},{"text":"||||","bold":true,"color":"dark_gray"},{"text":"〈","color":"yellow"}]

execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 23 run title @s title ""
execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 23 run title @s subtitle [{"text":"〉","color":"yellow"},{"text":"|||","bold":true,"color":"dark_gray"},{"text":"|||||","bold":true,"color":"red"},{"text":"|||","bold":true,"color":"dark_gray"},{"text":"〈","color":"yellow"}]

execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 22 run title @s title ""
execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 22 run title @s subtitle [{"text":"〉","color":"yellow"},{"text":"||","bold":true,"color":"dark_gray"},{"text":"|||||","bold":true,"color":"red"},{"text":"||","bold":true,"color":"dark_gray"},{"text":"〈","color":"yellow"}]

execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 21 run title @s title ""
execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 21 run title @s subtitle [{"text":"〉","color":"yellow"},{"text":"|","bold":true,"color":"dark_gray"},{"text":"|||||","bold":true,"color":"red"},{"text":"|","bold":true,"color":"dark_gray"},{"text":"〈","color":"yellow"}]

execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 20 run title @s title ""
execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 20 run title @s subtitle [{"text":"〉","color":"yellow"},{"text":"|||||","bold":true,"color":"gold"},{"text":"〈","color":"yellow"}]

execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 19 run playsound minecraft:block.note_block.hat player @s ~ ~ ~ 1 2
execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 19 run title @s title ""
execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 19 run title @s subtitle [{"text":"〉","color":"yellow"},{"text":"|||","bold":true,"color":"gold"},{"text":"〈","color":"yellow"}]

execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 18 run title @s title ""
execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 18 run title @s subtitle [{"text":"〉","color":"yellow"},{"text":"|","bold":true,"color":"gold"},{"text":"〈","color":"yellow"}]

execute if score @s[tag=rapier_lunge_check] rapierBackStepTimer matches 17..19 run function api:explosion_motion/local_motion_core {x:0,y:0,z:2}
execute if score @s[tag=rapier_lunge_check] rapierBackStepTimer matches 17..19 run function api:explosion_motion/absolute_motion_core {x:0,y:-0.8,z:0}
execute if score @s[tag=rapier_lunge_check] rapierBackStepTimer matches 17..19 run attribute @s minecraft:attack_damage modifier add manosaba:rapier 18 add_value
execute if score @s[tag=rapier_lunge_check] rapierBackStepTimer matches 17..19 run attribute @s minecraft:attack_speed modifier add manosaba:rapier 1024 add_value
execute if score @s[tag=rapier_lunge_check] rapierBackStepTimer matches 17..19 run scoreboard players set @s rapierLungeSuccessBoolean 1
execute if score @s[tag=rapier_lunge_check] rapierBackStepTimer matches 17..19 run tag @s remove rapier_lunge_valid
execute if score @s[tag=rapier_lunge_check] rapierBackStepTimer matches 17..19 run title @s title ""
execute if score @s[tag=rapier_lunge_check] rapierBackStepTimer matches 17 run title @s subtitle [{"text":"- ","color":"yellow"},{"text":"Late 🗡 Late","color":"red"},{"text":" -","color":"yellow"}]
execute if score @s[tag=rapier_lunge_check] rapierBackStepTimer matches 17 run playsound minecraft:item.mace.smash_ground_heavy player @a ~ ~ ~ 1 1.3
execute if score @s[tag=rapier_lunge_check] rapierBackStepTimer matches 19 run title @s subtitle [{"text":"- ","color":"yellow"},{"text":"Early 🗡 Early","color":"blue"},{"text":" -","color":"yellow"}]
execute if score @s[tag=rapier_lunge_check] rapierBackStepTimer matches 19 run playsound minecraft:item.mace.smash_ground_heavy player @a ~ ~ ~ 1 1.3
execute if score @s[tag=rapier_lunge_check] rapierBackStepTimer matches 18 run title @s subtitle [{"text":"- ","color":"red"},{"text":"Perfect 🗡 Perfect","color":"dark_red"},{"text":" -","color":"red"}]
execute if score @s[tag=rapier_lunge_check] rapierBackStepTimer matches 18 run playsound minecraft:item.mace.smash_ground_heavy player @a ~ ~ ~ 1 0.5
execute if score @s[tag=rapier_lunge_check] rapierBackStepTimer matches 18 run effect give @s resistance 1 2 false

execute as @s[tag=rapier_lunge_check] unless score @s rapierBackStepTimer matches 17..19 run playsound minecraft:entity.player.attack.nodamage player @a ~ ~ ~ 1 0
execute as @s[tag=rapier_lunge_check] unless score @s rapierBackStepTimer matches 17..19 run playsound minecraft:block.note_block.didgeridoo player @s ~ ~ ~ 1 0
execute as @s[tag=rapier_lunge_check] unless score @s rapierBackStepTimer matches 17..19 run title @s title [{"text":"∅","color":"dark_red"}]

tag @s[tag=rapier_lunge_check] remove rapier_lunge_check

execute as @s[scores={rapierLungeSuccessBoolean=1}] run particle minecraft:enchanted_hit ~ ~1 ~ 0.5 0.5 0.5 0.2 10 normal
execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 17 unless score @s rapierLungeSuccessBoolean matches 1 run title @s title ""
execute if score @s[tag=rapier_lunge_valid] rapierBackStepTimer matches 17 unless score @s rapierLungeSuccessBoolean matches 1 run title @s subtitle [{"text":"∅","color":"dark_red"}]

execute if score @s rapierBackStepTimer matches 8 run attribute @s minecraft:attack_damage modifier remove manosaba:rapier
execute if score @s rapierBackStepTimer matches 8 run attribute @s minecraft:attack_speed modifier remove manosaba:rapier
execute if score @s[scores={rapierLungeSuccessBoolean=1}] rapierBackStepTimer matches 8 run scoreboard players reset @s rapierLungeSuccessBoolean


execute if score @s rapierBackStepTimer matches 1 run tag @s remove rapier_lunge_valid
#execute if score @s rapierBackStepTimer matches 1.. run scoreboard players remove @s rapierBackStepTimer 1