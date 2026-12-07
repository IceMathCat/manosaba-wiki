#目标命中效果


#添加目标标签
tag @s add fearing
#移除射手标签
tag @e[tag=fear_shooter] remove fear_shooter
#虚弱效果
effect give @s weakness 5 20
#恐惧效果
scoreboard players set @s fear_time 60
schedule function props_mtiao:effection/dart/fear/fear_tick 1t
#音效粒子
playsound entity.warden.sonic_boom player @a ~ ~ ~ 1 1.5
playsound entity.ghast.scream player @a ~ ~ ~ 0.8 1.2
particle minecraft:spore_blossom_air ~ ~1 ~ 0.5 0.5 0.5 0.1 30 force
particle minecraft:soul ~ ~0.5 ~ 0.3 0.3 0.3 0.05 20 force