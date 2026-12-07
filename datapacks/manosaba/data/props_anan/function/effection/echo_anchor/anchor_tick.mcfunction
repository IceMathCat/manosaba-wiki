# 全局循环：每20tick调用锚点处理
execute as @e[type=armor_stand,tag=anchor] run function props_anan:effection/echo_anchor/anchor_test
#计时
scoreboard players add @e[type=armor_stand,tag=anchor] exist_time 1
#execute as @e[type=armor_stand,tag=anchor] run scoreboard players add @s radar_timer 1

# 当计时器达到3时，触发圆环并重置
#execute as @e[type=armor_stand,tag=anchor,scores={radar_timer=3..}] run function props_anan:effection/echo_anchor/spread_ring/spread_ring
#execute as @e[type=armor_stand,tag=anchor,scores={radar_timer=3..}] run scoreboard players set @s radar_timer 0
#终止
execute as @e[type=armor_stand,tag=anchor,scores={exist_time=60..}] run function props_anan:effection/echo_anchor/anchor_finish/id_get
#自循环
execute if entity @e[type=armor_stand,tag=anchor,limit=1] run schedule function props_anan:effection/echo_anchor/anchor_tick 1s replace



