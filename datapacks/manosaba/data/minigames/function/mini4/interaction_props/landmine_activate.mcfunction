tp @s ~ ~1 ~
execute if score @s g4BoatHealth matches 1.. run scoreboard players remove @s g4BoatHealth 30
execute if score @s g4BoatHealth matches ..0 run function minigames:mini4/main/boat/destroy
execute if score @s g4BoatHealth matches 1.. run scoreboard players set @s g4OutControl 10
playsound minecraft:entity.generic.explode player @a ~ ~ ~ 2 0
particle minecraft:explosion ~ ~ ~ 1 0.5 1 1 20 normal
