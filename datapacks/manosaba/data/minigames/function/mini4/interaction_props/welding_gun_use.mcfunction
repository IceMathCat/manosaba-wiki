playsound minecraft:block.grindstone.use player @a ~ ~ ~ 3 0
execute on vehicle run scoreboard players add @s g4BoatHealth 20
execute on vehicle if score @s g4BoatHealth matches 100.. run scoreboard players set @s g4BoatHealth 100
advancement revoke @s only minigames:g4/welding_gun