#高爆箭
execute at @s run particle block{block_state:{Name:tnt}} ~ ~ ~ 0.1 0.1 0.1 0.1 4 normal
execute if entity @s[nbt={inGround:1b}] at @s run summon tnt ~ ~0.5 ~ {fuse:10,Tags:["g3_tnt"]}
execute if entity @s[nbt={inGround:1b}] at @s run playsound minecraft:entity.tnt.primed block @a ~ ~ ~ 6 2
execute if entity @s[nbt={inGround:1b}] run kill @s