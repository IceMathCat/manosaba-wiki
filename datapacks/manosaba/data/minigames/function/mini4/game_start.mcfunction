#stopsound
stopsound @a[scores={Playing=2}]

#调用初始化
function minigames:mini4/init/score_init
#重置
function minigames:mini4/init/reset
#随机地图&传送
execute store result score minigame:data g4RandomMap run random value 1..3
execute if score minigame:data g4RandomMap matches 1 run tp @a[scores={Playing=2}] 0 16 2800
execute if score minigame:data g4RandomMap matches 2 run tp @a[scores={Playing=2}] 0 16 3000
execute if score minigame:data g4RandomMap matches 3 run tp @a[scores={Playing=2}] 0 16 3200

#调用简介API
function minigames:api/start_msg {\
    name:"F-78固定桨歼击船",\
    color:"#79ffe9",\
    desc:"船变成战斗船了！\n你的船初始拥有100生命值\n你可以使用冲撞和机炮攻击别人的船\n机炮命中伤害为4点，冲撞时你需要比对手速度更高才能造成伤害，自身速度越高冲撞伤害越高\n别忘了收集场上的道具！（障碍赛地图无道具）",\
    target:"击败你眼前的一切对手！",\
}

#sound
execute as @a[scores={Playing=2}] at @s run playsound entity.experience_orb.pickup ambient @s ~ ~ ~ 0.5 1.25

effect give @a[scores={Playing=2}] resistance infinite 4 true
#attribute
execute as @a[scores={Playing=2}] run function minigames:mini4/init/attributes_add
#stat set
scoreboard players set minigame:data miniGaming 1
#开始主进程
schedule function minigames:mini4/main/player_spread 5s
schedule function minigames:mini4/main/game_process 5s
#bgm
schedule function minigames:mini4/main/bgm_start 5s
execute if score minigame:data g4RandomMap matches 2.. run schedule function minigames:mini4/main/loot_spawn 15s