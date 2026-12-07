# 获取当前速度等级
execute store result score @s gourmet_speed run scoreboard players get @s gourmet_speed

# 已达上限的提示（分数≥3时）
execute as @a if score @s TalentSort matches 5 if score @s gourmet_speed matches 3.. run tellraw @s [{"text":"已经跑的够快了...","color":"white"}]

# +1分
scoreboard players add @s gourmet_speed 1

# 仅在分数为1-3时设置速度
execute as @a if score @s TalentSort matches 5 if score @s gourmet_speed matches 1 run attribute @s minecraft:movement_speed base set 0.110
execute as @a if score @s TalentSort matches 5 if score @s gourmet_speed matches 2 run attribute @s minecraft:movement_speed base set 0.120
execute as @a if score @s TalentSort matches 5 if score @s gourmet_speed matches 3 run attribute @s minecraft:movement_speed base set 0.130

# 显示升级信息
execute as @a if score @s TalentSort matches 5 if score @s gourmet_speed matches 1 run tellraw @s [{"text":"*  速度提升了 (1/3)","color":"green"}]
execute as @a if score @s TalentSort matches 5 if score @s gourmet_speed matches 2 run tellraw @s [{"text":"*  速度提升了 (2/3)","color":"green"}]
execute as @a if score @s TalentSort matches 5 if score @s gourmet_speed matches 3 run tellraw @s [{"text":"*  速度提升了 (3/3-已达上限)","color":"green"}]

# 特效（仅在有速度变化时播放）
execute as @a if score @s TalentSort matches 5 if score @s gourmet_speed matches 1..3 run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 1 1.2
