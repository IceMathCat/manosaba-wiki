##玩家组件
##数据组件
scoreboard players reset @a g5captureProgress
scoreboard players reset @a g5checkEnderPearl
#entity
execute positioned -55.5 44 3977.5 as @e[type=ender_pearl,distance=0..200] run kill @s
execute positioned -55.5 44 3977.5 as @e[type=end_crystal,distance=0..200] run kill @s
#effect
effect clear @a[scores={Playing=2}] resistance
#item
clear @a[scores={Playing=2}]