#stopsound
stopsound @a[scores={Playing=2}]

#调用初始化
function minigames:mini1/init/score_init
#重置
function minigames:mini1/init/reset

#调用简介API
function minigames:api/start_msg {\
    name:"波波集",\
    color:"#79ffe9",\
    desc:"系统会按节奏分配操作道具，每轮玩家能够选择一种操作进行\n每轮会先给予玩家『集』与『盾』\n⭐  使用『集』将获得一层攻击点数（上限为4）\n⭐  使用『盾』将使玩家免疫他人当前回合的攻击（无法连续两回合使用）\n随后会给予玩家『波』\n⭐  使用『波』将消耗掉所有攻击点数发射一道光波，被波命中的玩家将会受到等同于发射者攻击点数的伤害并清空已累计的攻击点数值",\
    target:"击败你眼前的一切对手！",\
}

#sound
execute as @a[scores={Playing=2}] at @s run playsound entity.experience_orb.pickup ambient @s ~ ~ ~ 0.5 1.25

#attribute
execute as @a[scores={Playing=2}] run function minigames:mini1/init/attributes_add

#stat set
scoreboard players set minigame:data miniGaming 1

#bgm
schedule function minigames:mini1/main/bgm_start 5s

#开始主进程
schedule function minigames:mini1/main/rhythm_progress 5s