
#经过状态重置 --判定动点是否经过预设路径点
scoreboard players set @e[type=armor_stand,tag=WayLine,tag=Line1] line1up 0
scoreboard players set @e[type=armor_stand,tag=WayLine,tag=Line1] line1down 0
scoreboard players set @e[type=armor_stand,tag=WayLine,tag=Line2] line2up 0
scoreboard players set @e[type=armor_stand,tag=WayLine,tag=Line2] line2down 0

#玩家展示状态重置 --决定玩家是否能看到某方向路线演示
scoreboard players set @a line1up 0
scoreboard players set @a line1down 0
scoreboard players set @a line2up 0
scoreboard players set @a line2down 0

