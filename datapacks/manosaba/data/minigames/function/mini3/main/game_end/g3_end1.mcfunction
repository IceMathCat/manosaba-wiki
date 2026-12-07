##正常胜利结局

#schedule clear
schedule clear minigames:mini3/main/game_process

#temp tag +
tag @a[scores={Playing=2,miniFailed=0}] add miniWinner

#title time
title @a[scores={Playing=2}] times 10 70 20

#title -Winner
title @a[tag=miniWinner] title [{text:"胜利",color:green,bold:true}]
title @a[tag=miniWinner] subtitle [{text:"你成功披荆斩棘，获得了本场游戏的胜利~",color:gray}]

#title -all Playing=2
title @a[scores={Playing=2},tag=!miniWinner] title [{text:"游戏结束",color:red,bold:true}]
title @a[scores={Playing=2},tag=!miniWinner] subtitle [{text:"本场赢家: ",color:gray},{selector:"@a[tag=miniWinner]",color:red,italic:false}]

#text -Winner
tellraw @a[tag=miniWinner] [{text:"*  ",color:white,italic:false},{text:"恭喜你赢得了本场游戏，获得了  ",color:green,italic:false},{text:"100",color:red,italic:false},{text:" 点",color:green,italic:false},{text:"『悖演残响』",color:"#A905B8",italic:false,underlined:true,hover_event:{action:"show_text",value:[{text:"可以用于购买干涉事件，干涉场上目前仍然存活的玩家\n",color:yellow},{text:"(仅 『囚庭演定』 玩法)",color:gray}]}}]

#text -all Playing=2 -except Winner
tellraw @a[scores={Playing=2},tag=!miniWinner] [{text:"*  ",color:white,italic:false},{text:"恭喜玩家  ",color:green,italic:false},{selector:"@a[tag=miniWinner]",color:red,italic:false},{text:" 获得了本场小游戏的胜利！",color:green,italic:false}]

#sound -other
execute as @a[scores={Playing=2},tag=!miniWinner] at @s run playsound minecraft:entity.player.levelup ambient @s ~ ~ ~ 0.8 0.75

#sound -Winner
execute as @a[tag=miniWinner] at @s run playsound minecraft:entity.player.levelup ambient @s ~ ~ ~ 0.8 1.15

#score +
scoreboard players add @a[scores={Playing=2,miniFailed=0}] minigameScore 100

#temp tag -
tag @a remove miniWinner

#clear
clear @a[scores={Playing=2}]
##调用游戏结束
schedule function minigames:mini3/main/game_end/g3game_end 1s