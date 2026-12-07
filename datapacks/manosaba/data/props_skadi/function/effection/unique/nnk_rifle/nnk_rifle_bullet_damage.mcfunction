execute store result storage nnk_bullet_damage damage int 1 run scoreboard players get @e[type=minecraft:armor_stand,sort=nearest,tag=nnk_rifle_bullet,limit=1] nnkRifleDamage

execute anchored eyes positioned ^ ^ ^ run summon marker ~ ~ ~ {Tags:["nnk_rifle_headshot_position"]}


execute as @e[type=minecraft:marker,sort=nearest,tag=nnk_rifle_headshot_position,limit=1] store result storage nnk_bullet_headshot_check x1 int 1 run data get entity @s Pos[0] 1000
execute as @e[type=minecraft:marker,sort=nearest,tag=nnk_rifle_headshot_position,limit=1] store result storage nnk_bullet_headshot_check y1 int 1 run data get entity @s Pos[1] 1000
execute as @e[type=minecraft:marker,sort=nearest,tag=nnk_rifle_headshot_position,limit=1] store result storage nnk_bullet_headshot_check z1 int 1 run data get entity @s Pos[2] 1000

kill @e[type=minecraft:marker,sort=nearest,tag=nnk_rifle_headshot_position,limit=1]


execute as @e[type=minecraft:armor_stand,sort=nearest,tag=nnk_rifle_bullet,limit=1] store result storage nnk_bullet_headshot_check x2 int 1 run data get entity @s Pos[0] 1000
execute as @e[type=minecraft:armor_stand,sort=nearest,tag=nnk_rifle_bullet,limit=1] store result storage nnk_bullet_headshot_check y2 int 1 run data get entity @s Pos[1] 1000
execute as @e[type=minecraft:armor_stand,sort=nearest,tag=nnk_rifle_bullet,limit=1] store result storage nnk_bullet_headshot_check z2 int 1 run data get entity @s Pos[2] 1000

execute if score @s player_scale matches 1150..1250 run data modify storage nnk_bullet_headshot_check distance set value 500
execute if score @s player_scale matches 1251..1350 run data modify storage nnk_bullet_headshot_check distance set value 600
execute if score @s player_scale matches 1351..1450 run data modify storage nnk_bullet_headshot_check distance set value 700
execute if score @s player_scale matches 1451..1500 run data modify storage nnk_bullet_headshot_check distance set value 800


execute store result score @s nnkRifleHeadshotCheck run function api:hitbox/start with storage nnk_bullet_headshot_check
execute if score @s nnkRifleHeadshotCheck matches 1 run function props_skadi:effection/unique/nnk_rifle/nnk_rifle_headshot



kill @e[type=minecraft:armor_stand,sort=nearest,tag=nnk_rifle_bullet,limit=1]
function props_skadi:effection/unique/nnk_rifle/nnk_rifle_bullet_damage_macro with storage nnk_bullet_damage