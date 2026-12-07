# 获取当前攻击距离等级
execute store result score @s gourmet_range run scoreboard players get @s gourmet_range

# 已达上限的提示（分数≥3时）
execute as @a if score @s TalentSort matches 5 if score @s gourmet_range matches 3.. run tellraw @s [{"text":"已经够不到更远了...","color":"white"}]

# +1分
scoreboard players add @s gourmet_range 1

# 仅在分数为1-3时设置攻击距离
execute as @a if score @s TalentSort matches 5 if score @s gourmet_range matches 1 run attribute @s minecraft:entity_interaction_range base set 3.33
execute as @a if score @s TalentSort matches 5 if score @s gourmet_range matches 2 run attribute @s minecraft:entity_interaction_range base set 3.66
execute as @a if score @s TalentSort matches 5 if score @s gourmet_range matches 3 run attribute @s minecraft:entity_interaction_range base set 4

# 显示升级信息
execute as @a if score @s TalentSort matches 5 if score @s gourmet_range matches 1 run tellraw @s [{"text":"*  攻击距离提升了 (1/3)","color":"green"}]
execute as @a if score @s TalentSort matches 5 if score @s gourmet_range matches 2 run tellraw @s [{"text":"*  攻击距离提升了 (2/3)","color":"green"}]
execute as @a if score @s TalentSort matches 5 if score @s gourmet_range matches 3 run tellraw @s [{"text":"*  攻击距离提升了 (3/3-已达上限)","color":"green"}]

# 特效（仅在有攻击距离变化时播放）
execute as @a if score @s TalentSort matches 5 if score @s gourmet_range matches 1..3 run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 1 1.2
