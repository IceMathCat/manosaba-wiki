#破片箭
execute at @s run particle minecraft:crit ~ ~ ~ 0.05 0.05 0.05 0.01 3 normal
execute if entity @s[nbt={inGround:1b}] at @s as @e[distance=0..3] run damage @s 4 minecraft:mob_projectile
execute if entity @s[nbt={inGround:1b}] at @s run playsound minecraft:item.trident.hit block @a ~ ~ ~ 2 0
execute if entity @s[nbt={inGround:1b}] run kill @s