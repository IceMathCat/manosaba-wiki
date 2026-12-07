# 调用斩杀粒子
execute as @e[type=!item,tag=jd_target,limit=1] at @s run function props_anan:effection/judge_anan/particle/jd_strike

# 致命伤害
execute as @e[type=!item,tag=jd_target,limit=1] at @s run function props_anan:effection/judge_anan/kill_target

# 清理标签
execute as @e[type=!item,tag=jd_target,limit=1] at @s run tag @s remove jd_target
tag @s remove caster