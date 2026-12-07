tp @s ~ ~1 ~
execute if score @s g4BoatHealth matches 1.. run scoreboard players remove @s g4BoatHealth 5
execute if score @s g4BoatHealth matches ..0 run function minigames:mini4/main/boat/destroy
execute if score @s g4BoatHealth matches 1.. run scoreboard players set @s g4OutControl 60
playsound minecraft:entity.villager.no player @a ~ ~ ~ 2 1
playsound minecraft:entity.generic.explode player @a ~ ~ ~ 2 2
particle minecraft:angry_villager ~ ~ ~ 1 0.5 1 1 20 normal
