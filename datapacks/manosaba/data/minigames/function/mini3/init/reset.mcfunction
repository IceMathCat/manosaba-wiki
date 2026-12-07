##玩家组件
##数据组件
#entity
kill @e[type=arrow,tag=g3_arrow]
kill @e[type=tnt,tag=g3_tnt]
kill @e[type=creeper,tag=g3_creeper]
kill @e[type=area_effect_cloud,tag=g3_area_effect_cloud]
#effect
effect clear @a[scores={Playing=2}] resistance
effect clear @a[scores={Playing=2}] invisibility
effect clear @a[scores={Playing=2}] bad_omen
effect clear @a[scores={Playing=2}] unluck
effect clear @a[scores={Playing=2}] luck
effect clear @a[scores={Playing=2}] health_boost
#item
clear @a[scores={Playing=2}]
#重置地图（结构方块）
fill 22 22 2078 23 22 2077 minecraft:redstone_block
#递归解除
schedule clear minigames:mini3/main/loot
schedule clear minigames:mini3/main/game_process
schedule clear minigames:mini3/main/glowing
#attribute
execute as @a[scores={Playing=2}] run function minigames:mini3/init/attributes_remove
#score
scoreboard players set @a[scores={Playing=2}] deadtest 0