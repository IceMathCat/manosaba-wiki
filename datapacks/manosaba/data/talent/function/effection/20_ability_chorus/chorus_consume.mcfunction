advancement revoke @s only talent:20_ability_chorus/chorus_consume

execute unless entity @s[tag=chorus_talent] run return 0

execute store result score #burden tmp run scoreboard players get @s chorus_burden
scoreboard players add @s chorus_burden 1
schedule function talent:effection/20_ability_chorus/reduce_burden 60s replace

tag @s add chorus_caster

execute if score #burden tmp matches 0..2 run effect give @s minecraft:slowness 5 0
execute if score #burden tmp matches 3..5 run effect give @s minecraft:slowness 5 1
execute if score #burden tmp matches 6.. run effect give @s minecraft:slowness 10 2

execute if score #burden tmp matches 3.. run function talent:effection/20_ability_chorus/self_penalty

execute if score #burden tmp matches 0..2 at @s as @a[distance=..10,tag=!chorus_caster] run function talent:effection/20_ability_chorus/ally_buff
execute if score #burden tmp matches 3..5 at @s as @a[distance=..10,tag=!chorus_caster] run function talent:effection/20_ability_chorus/ally_mixed
execute if score #burden tmp matches 6.. at @s as @a[distance=..10,tag=!chorus_caster] run function talent:effection/20_ability_chorus/ally_chaos

tag @s remove chorus_caster