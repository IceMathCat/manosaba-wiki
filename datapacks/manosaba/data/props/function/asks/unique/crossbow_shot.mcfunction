advancement revoke @s only props:crossbow_shot_mainhand
advancement revoke @s only props:crossbow_shot_offhand
execute as @n[type=spectral_arrow,nbt={HasBeenShot:0b}] run data modify entity @s Duration set value 0

execute as @n[type=arrow,nbt={HasBeenShot:0b}] store result entity @s Motion[0] double 0.00025 run data get entity @s Motion[0] 10000
execute as @n[type=arrow,nbt={HasBeenShot:0b}] store result entity @s Motion[1] double 0.00025 run data get entity @s Motion[1] 10000
execute as @n[type=arrow,nbt={HasBeenShot:0b}] store result entity @s Motion[2] double 0.00025 run data get entity @s Motion[2] 10000
execute as @n[type=arrow,nbt={HasBeenShot:0b}] run data modify entity @s damage set value 1