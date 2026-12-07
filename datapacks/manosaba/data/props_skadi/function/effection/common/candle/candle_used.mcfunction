execute if items entity @s weapon.offhand minecraft:gunpowder[minecraft:custom_data={empty_matchbox:1b}] at @s run playsound minecraft:entity.zombie.infect player @a ~ ~ ~ 1 2
execute if items entity @s weapon.offhand minecraft:gunpowder[minecraft:custom_data={empty_matchbox:1b}] at @s run particle minecraft:smoke ~ ~1 ~ 0.5 0.5 0.5 0.01 10 normal
execute if items entity @s weapon.offhand minecraft:gunpowder[minecraft:custom_data={empty_matchbox:1b}] at @s run function props_skadi:give/common/green/burning_candle

advancement revoke @s only props_skadi:candle

execute unless items entity @s weapon.offhand minecraft:gunpowder[minecraft:custom_data={empty_matchbox:1b}] run function props_skadi:give/common/green/candle