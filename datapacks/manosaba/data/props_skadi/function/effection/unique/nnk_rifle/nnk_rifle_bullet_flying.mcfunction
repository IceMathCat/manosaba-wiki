tp @s ^ ^ ^0.5
scoreboard players add @s nnkRifleBulletAge 1
execute if score @s nnkRifleBulletAge matches 10.. run scoreboard players remove @s nnkRifleDamage 1
execute if score @s nnkRifleBulletAge matches 10.. run scoreboard players set @s nnkRifleBulletAge 0
execute unless block ~ ~ ~ air run scoreboard players remove @s nnkRifleDamage 1

execute as @a[scores={ready=1,dead=0},tag=!nnk_rifle,tag=!nnk_debug] at @s run function props_skadi:effection/unique/nnk_rifle/nnk_rifle_hitbox_check
#execute as @a[scores={ready=1,dead=0},tag=!nnk_rifle,tag=!nnk_debug] at @s anchored eyes positioned ^ ^ ^ positioned ~-0.5 ~-0.5 ~-0.5 if entity @e[type=armor_stand,tag=nnk_rifle_bullet,dx=0,dy=0.2,dz=0] run say 2




execute if score @s nnkRifleDamage matches ..0 run kill @s