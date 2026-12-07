# 获取当前生命等级
execute store result score @s gourmet_health run scoreboard players get @s gourmet_health

# 已达上限的提示（分数≥2时）
execute as @a if score @s TalentSort matches 5 if score @s gourmet_health matches 3.. run tellraw @s [{"text":"还行，现在觉得没那么难吃了...","color":"white"}]

# +1分
scoreboard players add @s gourmet_health 1

# 仅在分数为1，2时设置生命
execute as @a if score @s TalentSort matches 5 if score @s gourmet_health matches 2 run function props_tiroaw:api/health_operation/data_get {"data":-1}
execute as @a if score @s TalentSort matches 5 if score @s gourmet_health matches 3 run function props_tiroaw:api/health_operation/data_get {"data":-2}

# 显示升级信息
execute as @a if score @s TalentSort matches 5 if score @s gourmet_health matches 2 run tellraw @s [{"text":"*  生命降低了 (1/2)","color":"red"}]
execute as @a if score @s TalentSort matches 5 if score @s gourmet_health matches 3 run tellraw @s [{"text":"*  生命降低了 (2/2)","color":"red"}]


# 特效（仅在有生命变化时播放）
execute as @a if score @s TalentSort matches 5 if score @s gourmet_health matches 1..3 run playsound entity.elder_guardian.curse master @s ~ ~ ~ 1 1.2