#光粒
execute if entity @s[nbt={HasBeenShot:0b}] store result entity @s Motion[0] double 0.0003 run data get entity @s Motion[0] 10000
execute if entity @s[nbt={HasBeenShot:0b}] store result entity @s Motion[1] double 0.0003 run data get entity @s Motion[1] 10000
execute if entity @s[nbt={HasBeenShot:0b}] store result entity @s Motion[2] double 0.0003 run data get entity @s Motion[2] 10000
data modify entity @s[nbt={HasBeenShot:0b}] damage set value 3.0d


execute if score minigame:data g3randomMode matches 10 if entity @s[nbt={HasBeenShot:0b}] at @s run playsound minecraft:entity.lightning_bolt.thunder player @a[scores={Playing=2}] ~ ~ ~ 16 2
execute if score minigame:data g3randomMode matches 10 if entity @s[nbt={HasBeenShot:0b}] at @s run playsound minecraft:entity.ghast.shoot player @a[scores={Playing=2}] ~ ~ ~ 16 0
execute if score minigame:data g3randomMode matches 10 if entity @s[nbt={HasBeenShot:0b}] at @s run playsound minecraft:entity.lightning_bolt.impact player @a[scores={Playing=2}] ~ ~ ~ 16 0
execute if score minigame:data g3randomMode matches 10 if entity @s[nbt={HasBeenShot:0b}] at @s run playsound minecraft:entity.warden.sonic_boom player @a[scores={Playing=2}] ~ ~ ~ 16 0

execute if score minigame:data g3randomMode matches 1..9 at @s run particle end_rod ~ ~ ~ 0.1 0.1 0.1 0.1 40 normal

execute if entity @s[nbt={inGround:1b}] on origin run attribute @s max_health base set 4
execute if entity @s[nbt={inGround:1b}] on origin at @s run playsound minecraft:block.respawn_anchor.deplete player @a ~ ~ ~ 1 2
execute if entity @s[nbt={inGround:1b}] run kill @s