##无人胜利

#schedule clear
schedule clear minigames:mini1/main/rhythm_progress

#title time
title @a[scores={Playing=2}] times 10 70 20

#title -all Playing=2
title @a[scores={Playing=2}] title [{text:"游戏结束",color:red,bold:true}]
title @a[scores={Playing=2}] subtitle [{text:"本场游戏没有赢家...",color:gray}]

#text -all Playing=2
tellraw @a[scores={Playing=2}] [{text:"*  ",color:white,italic:false},{text:"游戏结束，本场游戏无人获胜...  ",color:red,italic:false}]

#sound -Winner
execute as @a[scores={Playing=2}] at @s run playsound minecraft:entity.player.levelup ambient @s ~ ~ ~ 0.8 0.3

##调用游戏结束
schedule function minigames:mini1/main/game_end/g1game_end 1s