execute if score @s rapierBlockTimer matches 1 unless entity @s[tag=rapier_block_success] run effect give @s weakness 4 1 false
execute if score @s rapierBlockTimer matches 1 unless entity @s[tag=rapier_block_success] run scoreboard players set @s rapierBackStepCD 80
execute if score @s rapierBlockTimer matches 1 unless entity @s[tag=rapier_block_success] at @s run playsound minecraft:item.shield.break player @a ~ ~ ~ 1 1
execute if score @s rapierBlockTimer matches 1 at @s run tag @s remove rapier_block_success
execute if score @s rapierBlockTimer matches 1.. run scoreboard players remove @s rapierBlockTimer 1
