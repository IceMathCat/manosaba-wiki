

execute anchored eyes run summon armor_stand ^ ^ ^0.1 {Invulnerable:1b,Invisible:1b,Marker:1b,Silent:1b,Tags:["nnk_rifle_bullet","nnk_rifle_bullet_0t"]}

execute anchored eyes as @e[type=armor_stand,tag=nnk_rifle_bullet_0t] run rotate @s ~ ~
$scoreboard players set @e[type=armor_stand,tag=nnk_rifle_bullet_0t] nnkRifleDamage $(damage)
$execute as @e[type=armor_stand,tag=nnk_rifle_bullet_0t] at @s run function api:camera_shaking/camera_shaking_core {x_yaw:$(dispersion),y_yaw:$(dispersion)}
scoreboard players set @e[type=armor_stand,tag=nnk_rifle_bullet_0t] nnkRifleBulletAge -20

execute as @e[type=armor_stand,tag=nnk_rifle_bullet_0t] at @s run function props_skadi:effection/unique/nnk_rifle/nnk_rifle_bullet_recursion
tag @e[type=armor_stand,tag=nnk_rifle_bullet_0t] remove nnk_rifle_bullet_0t