#启动自调用检测玩家
execute at @e[type=armor_stand,tag=magnet_bomb_marker] if entity @e[type=player,distance=..4] run function props_mtiao:effection/magent_bomb/explode
execute at @e[type=armor_stand,tag=magnet_bomb_marker] unless entity @e[type=player,distance=..4] run schedule function props_mtiao:effection/magent_bomb/ready 1t
