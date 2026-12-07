#stopsound
stopsound @a[scores={Playing=2}]

#调用初始化
function minigames:mini5/init/score_init
#重置
function minigames:mini5/init/reset

#调用简介API
function minigames:api/start_msg {\
    name:"反恐精英：MC攻势",\
    color:"#ffd500",\
    desc:"两代人的童年玩法\n作为T阵营，你需要淘汰所有CT阵营或者安装C4炸药并让其爆炸\n作为CT阵营，你需要淘汰所有T阵营或者拆除炸药",\
    target:"作为团队先赢下第5回合的队伍胜利",\
}

#sound
execute as @a[scores={Playing=2}] at @s run playsound entity.experience_orb.pickup ambient @s ~ ~ ~ 0.5 1.25

#attribute
execute as @a[scores={Playing=2}] run function minigames:mini6/init/attributes_add

#stat set
scoreboard players set minigame:data miniGaming 1



#bgm
schedule function minigames:mini6/main/bgm_start 8s
schedule function minigames:mini6/main/player_spread 8s
#tp @a[scores={Playing=2}] -55.5 75 3977.5
#开始主进程
schedule function minigames:mini6/main/game_process 8s