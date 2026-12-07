advancement revoke @s only props_anan:use_anan

tag @s add caster

execute as @e[type=!item,tag=!caster,distance=0.2..5,sort=nearest,limit=1,nbt={Invulnerable:0b}] at @s run tag @s add th_target

execute as @e[type=!item,tag=th_target,limit=1] at @s run damage @s 5 props_anan:damage
execute as @e[type=!item,tag=th_target,limit=1] at @s run effect give @s minecraft:levitation 5 3

# 播放前奏粒子
execute as @e[type=!item,tag=th_target,limit=1] at @s run function props_anan:effection/judge_anan/particle/th_charge

# 延迟1秒后斩杀
execute as @e[type=!item,tag=th_target,limit=1] at @s run schedule function props_anan:effection/judge_anan/target/th_delay 1.5s

# 无目标提示
execute unless entity @e[type=!item,tag=!caster,distance=0.2..5,sort=nearest,limit=1] run tellraw @s {"text":"无目标","color":"red"}