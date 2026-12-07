##接收参数 $(num) -小游戏序号
#title
title @a[scores={Playing=2}] times 10 70 20
title @a[scores={Playing=2}] subtitle [{text:"大厅小游戏即将开始！",color:green}]
title @a[scores={Playing=2}] title [{text:""}]
#sound
execute as @a[scores={Playing=2}] at @s run playsound entity.player.levelup ambient @s ~ ~ ~ 0.5 1.25

#scoreboard
scoreboard players set minigame:data miniGaming 1

#assign start
$schedule function minigames:mini$(num)/game_start 3s