scoreboard players remove @s nnkRifleMagazine 1
execute if score @s nnkRifleMagazine matches -1 run scoreboard players set @s nnkRifleMagazine 5
stopsound @a[distance=0..200] player minecraft:entity.warden.sonic_boom
stopsound @a[distance=0..200] player minecraft:entity.lightning_bolt.thunder
stopsound @a[distance=0..200] player minecraft:entity.firework_rocket.blast
stopsound @a[distance=0..200] player minecraft:item.trident.thunder

playsound minecraft:entity.warden.sonic_boom player @a ~ ~ ~ 16 0
playsound minecraft:entity.lightning_bolt.thunder player @a ~ ~ ~ 16 1

playsound minecraft:entity.firework_rocket.blast player @a ~ ~ ~ 16 0
playsound minecraft:item.trident.thunder player @a ~ ~ ~ 16 0.75

function api:explosion_motion/local_motion_core {x:0,y:0,z:-0.2}
rotate @s ~ ~-4



scoreboard players operation @s nnkRifleDamage = @s witchProg
scoreboard players operation @s nnkRifleDamage /= $10 nnkRifleDamage
scoreboard players operation @s nnkRifleDamage += $4 nnkRifleDamage

scoreboard players operation @s nnkRifleDispersion = @s witchProg
scoreboard players operation @s nnkRifleDispersion *= $200 nnkRifleDispersion
scoreboard players operation @s nnkRifleDispersion -= $20000 nnkRifleDispersion
scoreboard players operation @s nnkRifleDispersion *= $-1 nnkRifleDispersion

execute at @s unless block ~ ~-0.1 ~ air if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{type_specific:{type:"minecraft:player",input:{forward:0b,backward:0b,left:0b,right:0b,jump:0b}}}} run scoreboard players operation @s nnkRifleDispersion /= $2 nnkRifleDispersion
execute if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{type_specific:{type:"minecraft:player",input:{forward:0b,backward:0b,left:0b,right:0b,jump:0b,sneak:1b}}}} run scoreboard players operation @s nnkRifleDispersion /= $2 nnkRifleDispersion

execute store result storage nnk_bullet_parameter damage int 1 run scoreboard players get @s nnkRifleDamage
execute store result storage nnk_bullet_parameter dispersion int 1 run scoreboard players get @s nnkRifleDispersion

function props_skadi:effection/unique/nnk_rifle/nnk_rifie_fire_macro with storage nnk_bullet_parameter