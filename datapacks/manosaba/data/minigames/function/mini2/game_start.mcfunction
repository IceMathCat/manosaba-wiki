#stopsound
stopsound @a[scores={Playing=2}]

#调用初始化
function minigames:mini2/init/score_init
#重置
function minigames:mini2/init/reset

#调用简介API
function minigames:api/start_msg {\
    name:"掘战游戏",\
    color:"#ffd500",\
    desc:"经典玩法:\n让你的对手全部掉下去就行了！\n系统会从三种掘战游戏中随机抽取\n",\
    target:"击败你眼前的一切对手！",\
}

#sound
execute as @a[scores={Playing=2}] at @s run playsound entity.experience_orb.pickup ambient @s ~ ~ ~ 0.5 1.25

#attribute
execute as @a[scores={Playing=2}] run function minigames:mini2/init/attributes_add

#stat set
scoreboard players set minigame:data miniGaming 1

#bgm
schedule function minigames:mini2/main/bgm_start 5s
#随机模式
execute store result score minigame:data g2randomMode run random value 1..3
#scoreboard players set minigame:data g2randomMode 3
execute store result storage minigame:g2_random_mode num int 1.0 run scoreboard players get minigame:data g2randomMode
function minigames:mini2/main/mode_select/selection with storage minigame:g2_random_mode
#场地重置&玩家传送
clone 306 -9 991 355 -9 1079 206 -9 991
fill 206 39 1079 255 -8 991 air
tp @a[scores={Playing=2}] 231 -8 1035.5
#开始主进程
schedule function minigames:mini2/main/game_process 5s