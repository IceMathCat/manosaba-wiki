#强化破片箭
execute at @s run particle minecraft:crit ~ ~ ~ 0.1 0.1 0.1 0.04 6 normal
execute if entity @s[nbt={inGround:1b}] at @s as @e[distance=0..3] run damage @s 7 minecraft:mob_projectile
execute if entity @s[nbt={inGround:1b}] at @s run playsound minecraft:entity.firework_rocket.blast_far player @a ~ ~ ~ 1 0
execute if entity @s[nbt={inGround:1b}] run kill @s