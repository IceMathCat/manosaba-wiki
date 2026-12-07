#advancement reset
advancement revoke @s only minigames:lobby/miniunready

#return
execute unless score minigame:data miniGaming matches 0 run return fail

#stat change
scoreboard players set @s Playing 0

#刷新物品栏
execute as @a[scores={Playing=0}] run function minigames:lobby_inv/trigger_items/item/miniready

#msg
tellraw @a[scores={Playing=2}] [{text:"*  ",color:white,bold:false,italic:false},{text:"玩家 ",color:red,bold:false,italic:false},{selector:"@s",color:yellow,bold:true,italic:false},{text:" 将不再参加本场 ",color:red,bold:false,italic:false},{text:"『悖演间憩』",color:"#FFCC00",italic:false,bold:true},{text:" ...  ",color:red,bold:false,italic:false}]

#tele
tp @s -7 0 -198

#sound
execute at @s run playsound block.rooted_dirt.break ambient @a ~ ~ ~ 1 2
execute at @s run playsound block.suspicious_gravel.break ambient @a ~ ~ ~ 0.3 2
execute at @s run playsound block.moss.break ambient @a ~ ~ ~ 1 2
execute at @s run playsound block.note_block.pling ambient @s ~ ~ ~ 0.5 2
execute at @s run playsound entity.player.teleport ambient @s ~ ~ ~ 0.5 1
execute as @a[scores={Playing=2}] at @s run playsound ui.button.click ambient @s ~ ~ ~ 0.5 1.75
#item
function minigames:lobby_inv/trigger_items/item/miniready

#title
title @s times 10 70 20
title @s title ""
title @s subtitle [{text:"你将不再参加本场 ",color:red},{text:"『悖演间憩』",color:"#FFCC00",italic:false,bold:true},{text:" ...",color:red}]
#取消投票
trigger miniVoteTrigger set -1

##检测人数 < 2
#calc
execute as @a[scores={Playing=2}] run scoreboard players add minigame:data alive 1
#if
execute unless score minigame:data alive matches 2.. run scoreboard players reset minigame:data lobby_minus
execute unless score minigame:data alive matches 2.. run scoreboard players set minigame:data lobby_minus 0
execute unless score minigame:data alive matches 2.. run schedule clear minigames:lobby_inv/trigger_items/effection/mini_minus_progress
#reset
scoreboard players reset minigame:data alive