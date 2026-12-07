##玩家组件
##数据组件
#entity
kill @e[type=item_display,tag=g4_item_display]
kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{g4props:1b}}}}]
kill @e[type=#minigames:g4_boats,tag=g4_boat]
kill @e[type=#minigames:g4_boats,tag=g4_bullet]
kill @e[type=#minigames:g4_boats,tag=g4_bullet_new]
#effect
effect clear @a[scores={Playing=2}] resistance
effect clear @a[scores={Playing=2}] speed
#item
clear @a[scores={Playing=2}]
#重置地图（结构方块）
#fill 22 22 2078 23 22 2077 minecraft:redstone_block
#attribute
execute as @a[scores={Playing=2}] run attribute @s entity_interaction_range base set 3
execute as @a[scores={Playing=2}] run attribute @s scale base set 1
#递归解除
schedule clear minigames:mini4/main/game_process


