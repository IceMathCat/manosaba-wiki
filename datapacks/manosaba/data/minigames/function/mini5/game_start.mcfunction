#stopsound
stopsound @a[scores={Playing=2}]

#调用初始化
function minigames:mini5/init/score_init
#重置
function minigames:mini5/init/reset

#调用简介API
function minigames:api/start_msg {\
    name:"末影掘战",\
    color:"#ffd500",\
    desc:"占领中间的小岛一段时间，或者用水晶爆炸让你的对手全部掉下去！\n另外，你将会获得无限供应的末影珍珠！\n一些实用小技巧（珍珠闪光）：向你的脚下丢末影珍珠\n利用珍珠落地的伤害无敌帧从而在0.5s内完全规避来自水晶的击退",\
    target:"击败你眼前的一切对手，或者连续8秒占领中间的小岛！",\
}

#sound
execute as @a[scores={Playing=2}] at @s run playsound entity.experience_orb.pickup ambient @s ~ ~ ~ 0.5 1.25

#attribute
execute as @a[scores={Playing=2}] run function minigames:mini5/init/attributes_add

#stat set
scoreboard players set minigame:data miniGaming 1



#bgm
schedule function minigames:mini5/main/bgm_start 8s
schedule function minigames:mini5/main/player_spread 8s
tp @a[scores={Playing=2}] -55.5 75 3977.5
#开始主进程
schedule function minigames:mini5/main/game_process 8s