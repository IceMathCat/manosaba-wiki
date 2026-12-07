#极寒
advancement revoke @s only props_songbing:icy

tag @s add glacies

execute as @e[type=!item,tag=!glacies,distance=0.5..5,sort=nearest,nbt={Invulnerable:0b}] at @s run tag @s add fr_target

#冻结(禁止移动+跳跃)
execute as @e[type=!item,tag=fr_target,limit=1] at @s run effect give @s minecraft:slowness 5 255
execute as @e[type=!item,tag=fr_target,limit=1] at @s run attribute @s minecraft:jump_strength base set 0

#5秒后跳跃正常
execute as @e[type=!item,tag=fr_target,limit=1] at @s run schedule function props_songbing:effection/ice/normal 5s

# 播放前奏粒子
execute as @e[type=!item,tag=fr_target,limit=1] at @s run function props_songbing:effection/ice/particle/fr_charge

# 延迟1t后移除tag
execute as @e[type=!item,tag=fr_target,limit=1] at @s run schedule function props_songbing:effection/ice/target/fr_delay 1t

# 无目标提示
execute unless entity @e[type=!item,tag=!glacies,distance=0.5..5,sort=nearest,] run tellraw @s {"text":"无目标","color":"aqua"}