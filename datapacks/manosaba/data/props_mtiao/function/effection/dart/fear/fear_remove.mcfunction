#清除恐惧
effect clear @s weakness
tag @s remove fearing
playsound entity.player.breath player @a ~ ~ ~ 0.5 1
kill @e[type=armor_stand,tag=fear_stand]
scoreboard players reset @s fear_time
attribute @s minecraft:movement_speed base set 0.1
attribute @s minecraft:jump_strength base set 0.42
#撤销进度
advancement revoke @a only props_mtiao:fear_target