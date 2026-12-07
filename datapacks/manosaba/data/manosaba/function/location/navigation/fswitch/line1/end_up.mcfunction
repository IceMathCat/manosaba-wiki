
#清除动点
kill @e[tag=Line1up]
#经过状态重置
scoreboard players set @e[tag=WayLine,tag=Line1] line1up 0
#再循环判定
execute if entity @a[scores={line1up=1,ready=1,dead=0}] run function manosaba:location/navigation/fswitch/line1/start_up