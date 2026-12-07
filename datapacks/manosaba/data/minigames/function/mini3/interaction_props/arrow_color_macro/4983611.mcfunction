#湮灭箭
execute at @s run particle minecraft:witch ~ ~ ~ 0.1 0.1 0.1 0.04 6 normal
execute if entity @s[nbt={inGround:1b}] at @s as @e[distance=0..2] run damage @s 16 minecraft:mob_projectile
execute if entity @s[nbt={inGround:1b}] at @s run playsound minecraft:entity.warden.sonic_boom player @a ~ ~ ~ 1 2
execute if entity @s[nbt={inGround:1b}] run kill @s