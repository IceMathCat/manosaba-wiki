#音效粒子
playsound item.trident.hit_ground player @a ~ ~ ~ 1 1
particle cloud ~ ~0.5 ~ 0.5 0.5 0.5 0.35 82 force
#传送使用者
execute as @e[type=armor_stand,tag=gungnir_carrier,limit=1] at @s run tp @a[tag=gungnirthrow] ~ ~0.5 ~
#给玩家发放磨损后的投掷物
execute if entity @a[tag=gungnirthrow] as @a[tag=gungnirthrow] run function props_songbing:regive/common/gungnir/gungnir
#清除盔甲架
kill @s
#清除所有计划防误差
execute unless entity @e[type=armor_stand,tag=gungnir_carrier] run schedule clear props_songbing:effection/gungnir/onground

