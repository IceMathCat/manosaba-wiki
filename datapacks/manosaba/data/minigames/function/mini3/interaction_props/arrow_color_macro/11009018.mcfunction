#电击箭
execute at @s run particle electric_spark ~ ~ ~ 0.1 0.1 0.1 0.5 20 normal
execute if entity @s[nbt={inGround:1b}] at @s run summon lightning_bolt ~ ~ ~
execute if entity @s[nbt={inGround:1b}] at @s run particle minecraft:electric_spark ~ ~ ~ 2 2 2 5 500 normal
execute if entity @s[nbt={inGround:1b}] at @s run effect give @a[scores={Playing=2,miniFailed=0},distance=0..4] bad_omen 2 31 true
execute if entity @s[nbt={inGround:1b}] run kill @s