
##常态短时间多次离线
#重置 1
title @s[scores={offlineC=0}] subtitle [{text:"中途退出游戏可能造成预期外的错误",color:gray}]
title @s[scores={offlineC=0}] title [{text:"⚠ 注意 ⚠",color:red,bold:true}]
execute as @s[scores={offlineC=0}] run function manosaba:framework/reset/player_reset_playing
#重置 2
title @s[scores={offlineC=1}] subtitle [{text:"检测到可能是人为因素导致的退出，请停止异常操作",color:gray}]
title @s[scores={offlineC=1}] title [{text:"⚠ 注意 ⚠",color:red,bold:true}]
execute as @s[scores={offlineC=1}] run function manosaba:framework/reset/player_reset_playing
#重置 3
title @s[scores={offlineC=2}] subtitle [{text:"这是你的最后一次机会",color:gray}]
title @s[scores={offlineC=2}] title [{text:"⚠ 警告 ⚠",color:dark_red,bold:true}]
execute as @s[scores={offlineC=2}] run function manosaba:framework/reset/player_reset_playing
#踢出对局 4
execute as @s[scores={offlineC=3}] run function manosaba:framework/reset/player_reset
#sound
execute as @s at @s run playsound block.note_block.pling ambient @s ~ ~ ~ 0.5 0.5
#offlineC (+)
scoreboard players add @s offlineC 1