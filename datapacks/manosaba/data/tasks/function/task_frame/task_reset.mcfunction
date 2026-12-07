#minus
schedule clear tasks:task_frame/task_minus
#first_Day
schedule clear tasks:task_frame/daily_task_start
schedule clear tasks:frist_day_task/gather
schedule clear tasks:frist_day_task/gather_detect
schedule clear tasks:frist_day_task/warden_says/part1
schedule clear tasks:frist_day_task/warden_says/part2-1
schedule clear tasks:frist_day_task/warden_says/part2-1
schedule clear tasks:frist_day_task/warden_says/part3

schedule clear manosaba:game/exitprog/exitprog_display_start

function tasks:bossbar/task_bossbar_reset
scoreboard players set manosaba:data taskType 0
scoreboard players set manosaba:data taskNum 0
scoreboard players set manosaba:data day 0
scoreboard players set @a punishTimer 0
scoreboard players set @a punishPos 0

tag @a remove Magic_prohibition

data modify storage game:player.1 task set value []
data modify storage game:player.2 task set value []
data modify storage game:player.3 task set value []
data modify storage game:player.4 task set value []
data modify storage game:player.5 task set value []
data modify storage game:player.6 task set value []
data modify storage game:player.7 task set value []
data modify storage game:player.8 task set value []
data modify storage game:player.9 task set value []
data modify storage game:player.10 task set value []
data modify storage game:player.11 task set value []
data modify storage game:player.12 task set value []
data modify storage game:player.13 task set value []
data modify storage game:player.14 task set value []
data modify storage game:player.15 task set value []
data modify storage game:player.16 task set value []
data modify storage game:player.17 task set value []
data modify storage game:player.18 task set value []
data modify storage game:player.19 task set value []
data modify storage game:player.20 task set value []


#first day task reload
kill @e[type=item_display,tag=warden]
fill 439 5 476 442 9 476 air replace barrier
fill 452 5 496 452 9 502 air replace barrier
fill 450 5 505 430 8 505 air replace barrier
