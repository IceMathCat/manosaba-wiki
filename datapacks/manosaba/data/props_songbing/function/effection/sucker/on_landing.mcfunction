#音效粒子
playsound entity.chicken.egg player @a ~ ~ ~ 1 1
particle cloud ~ ~0.5 ~ 0.5 0.5 0.5 0.35 82 force
#传送使用者
execute as @e[type=armor_stand,tag=sucker_carrier,limit=1] at @s run tp @a[tag=suckerthrow] ~ ~0.5 ~
#清除盔甲架
kill @s
#清除所有计划防误差
execute unless entity @e[type=armor_stand,tag=sucker_carrier] run schedule clear props_songbing:effection/sucker/onground
#移除tag
tag @a[tag=suckerthrow,limit=1] remove suckerthrow
