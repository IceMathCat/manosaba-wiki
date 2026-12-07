effect give @a blindness 4 2 true
effect give @a slowness 4 2 true
kill @e[type=item_display,tag=warden]
playsound manosaba:flapped ambient @a 440.5 5 515 3 1
fill 439 5 476 442 9 476 air replace barrier
fill 452 5 496 452 9 502 air replace barrier
fill 450 5 505 430 8 505 air replace barrier

#完成记录
execute as @a run function tasks:task_frame/task_flow/finish_record

#清除路牌
kill @e[tag=firstdayTask_guide,type=text_display]

#魔法初始cd
function magics:magic_init_cd

#开启魔力值自然回复
function manosaba:framework/players/mp/regeneration

#启用物资点
schedule function supplies:supply_frame/supply_detect 1t

#延时调用 exitprog bar
schedule function manosaba:game/exitprog/exitprog_display_start 20s

#天赋15
scoreboard players set @a[scores={TalentSort=15}] witchProg 50