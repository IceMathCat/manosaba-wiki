##玩家组件
##数据组件
scoreboard players set minigame:data g2randomMode 0
advancement revoke @a[scores={Playing=2}] only minigames:g2/m1_bowvel_check_use
#entity
kill @e[type=item_display,tag=g2_bowvel_arrow_display]
kill @e[type=arrow,tag=g2_bowvel_arrow_entity]
kill @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{g2m2_props:1b}}}}]
kill @e[type=fireball,tag=g2m2_entity]
kill @e[type=breeze_wind_charge,tag=g2m2_entity]
kill @e[type=marker,tag=g2m2_marker]
kill @e[type=creeper,tag=g2m3_creeper]
kill @e[type=tnt,tag=g2m3_tnt]
#effect
effect clear @a[scores={Playing=2}] resistance
effect clear @a[scores={Playing=2}] speed
#item
clear @a[scores={Playing=2}]
#重置地板
clone 306 -9 991 355 -9 1079 206 -9 991
fill 206 39 1079 255 -8 991 air
#递归解除
schedule clear minigames:mini2/main/mode_select/game2_loot_spawn
schedule clear minigames:mini2/main/mode_select/game2_block_disappear
schedule clear minigames:mini2/main/mode_select/game3_bedrock_shovel