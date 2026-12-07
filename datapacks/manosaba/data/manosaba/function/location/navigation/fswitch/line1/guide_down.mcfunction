##自循环组件
execute as @n[type=armor_stand,tag=Line1down] at @s run tp @s ~ ~ ~ facing entity @n[tag=Line1,scores={line1down=0}]
execute as @n[type=armor_stand,tag=Line1down] at @s run tp @s ^ ^ ^1
#渲染轨迹
execute as @n[type=armor_stand,tag=Line1down] at @s run particle end_rod ~ ~ ~
#经过路径点
execute as @n[type=armor_stand,tag=Line1down] at @s as @n[tag=Line1,scores={line1down=0},distance=..0.6] run scoreboard players set @s line1down 1




##组件尾
#动点到终点
execute unless entity @n[type=armor_stand,scores={line1down=0},tag=Line1,tag=WayLine] run function manosaba:location/navigation/fswitch/line1/end_down
#玩家到达目的地判定
execute as @n[type=armor_stand,tag=B1F,tag=WayPoint,tag=FSwitch] at @s run scoreboard players set @a[scores={ready=1,dead=0,line1down=1},distance=..1.2] line1down 0
#自调用
execute if entity @n[type=armor_stand,scores={line1down=0},tag=Line1,tag=WayLine] if entity @a[scores={ready=1,dead=0,line1down=1}] run schedule function manosaba:location/navigation/fswitch/line1/guide_down 1t
