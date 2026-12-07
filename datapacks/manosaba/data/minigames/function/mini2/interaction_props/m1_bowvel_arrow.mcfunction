tag @s add g2_bowvel_arrow_entity
execute on vehicle if entity @s[nbt={inGround:1b}] at @s run playsound minecraft:block.snow.break block @a ~ ~ ~ 4 0
execute on vehicle if entity @s[nbt={inGround:1b}] at @s run particle block{block_state:{Name:snow_block}} ~ ~ ~ 1 1 1 1 50 normal
execute on vehicle if entity @s[nbt={inGround:1b}] at @s run fill ~-1 ~-1 ~-1 ~1 ~1 ~1 air replace snow_block
execute on vehicle if entity @s[nbt={inGround:1b}] at @s run kill @e[tag=g2_bowvel_arrow_entity,limit=2,sort=nearest,distance=0..1]
execute at @s unless entity @e[type=arrow,limit=1,sort=nearest,distance=0..1] run kill @s
