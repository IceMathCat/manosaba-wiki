
scoreboard players remove @s MP 1
scoreboard players add @s dMP 1

execute if score @s MP matches ..-1 run scoreboard players set @s MP 0