# 获取当前攻速等级
execute store result score @s gourmet_attack run scoreboard players get @s gourmet_attack

# 已达上限的提示（分数≥3时）
execute as @a if score @s TalentSort matches 5 if score @s gourmet_attack matches 3.. run tellraw @s [{"text":"已经打不了更快...","color":"white"}]

# +1分
scoreboard players add @s gourmet_attack 1

# 仅在分数为1-3时设置攻速
execute as @a if score @s TalentSort matches 5 if score @s gourmet_attack matches 1 run attribute @s minecraft:attack_speed base set 4.33
execute as @a if score @s TalentSort matches 5 if score @s gourmet_attack matches 2 run attribute @s minecraft:attack_speed base set 4.67
execute as @a if score @s TalentSort matches 5 if score @s gourmet_attack matches 3 run attribute @s minecraft:attack_speed base set 5.00

# 显示升级信息
execute as @a if score @s TalentSort matches 5 if score @s gourmet_attack matches 1 run tellraw @s [{"text":"*  攻速提升了 (1/3)","color":"green"}]
execute as @a if score @s TalentSort matches 5 if score @s gourmet_attack matches 2 run tellraw @s [{"text":"*  攻速提升了 (2/3)","color":"green"}]
execute as @a if score @s TalentSort matches 5 if score @s gourmet_attack matches 3 run tellraw @s [{"text":"*  攻速提升了 (3/3-已达上限)","color":"green"}]

# 特效（仅在有攻速变化时播放）
execute as @a if score @s TalentSort matches 5 if score @s gourmet_attack matches 1..3 run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 1 1.2


