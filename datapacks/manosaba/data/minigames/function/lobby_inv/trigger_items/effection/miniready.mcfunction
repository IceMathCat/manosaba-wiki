#advancement reset
advancement revoke @s only minigames:lobby/miniready

#return
execute unless score minigame:data miniGaming matches 0 run return fail

#stat change
scoreboard players set @s Playing 2

#刷新物品栏
execute as @a[scores={Playing=0}] run function minigames:lobby_inv/trigger_items/item/miniready

#msg
tellraw @a[scores={Playing=2}] [{text:"*  ",color:white,bold:false,italic:false},{text:"玩家 ",color:gold,bold:false,italic:false},{selector:"@s",color:yellow,bold:true,italic:false},{text:" 将参加本场 ",color:gold,bold:false,italic:false},{text:"『悖演间憩』",color:"#FFCC00",italic:false,bold:true},{text:" ...  ",color:gold,bold:false,italic:false}]

#tele
tp @s -20.0 -9.0 -118.0 0 0

#sound
execute at @s run playsound block.rooted_dirt.break ambient @a ~ ~ ~ 1 2
execute at @s run playsound block.suspicious_gravel.break ambient @a ~ ~ ~ 0.3 2
execute at @s run playsound block.moss.break ambient @a ~ ~ ~ 1 2
execute at @s run playsound block.note_block.pling ambient @s ~ ~ ~ 0.5 2
execute at @s run playsound entity.player.teleport ambient @s ~ ~ ~ 0.5 1
execute as @a[scores={Playing=2}] at @s run playsound ui.button.click ambient @s ~ ~ ~ 0.5 1.75
#item
function minigames:lobby_inv/trigger_items/item/miniunready

#title
title @s times 10 70 20
title @s title {text:"『悖演间憩』",color:"#FFCC00",italic:false,bold:true}
title @s subtitle [{text:"人数大于2人自动开始倒计时",color:red}]
#展示投票选项
execute unless entity @e[type=minecraft:marker,tag=minigame_vote_selected1] run function minigames:lobby_inv/trigger_items/effection/would_you_rather/vote_select
scoreboard players enable @s miniVoteTrigger
tellraw @s ["",{"text":" * 投票选择你这次想玩的小游戏！","color":"yellow"},"\n",{"text":"•","color":"gray"}," ",  {"text":"[","color":"gold","bold":true},  {"selector":"@e[type=minecraft:marker,tag=minigame_vote_selected1,limit=1]","click_event":  {"action":"run_command","command":"/trigger miniVoteTrigger set 1"}},{"text":"]","color":"gold","bold":true},"\n",  {"text":"•","color":"gray"}," ",{"text":"[","color":"gold","bold":true},  {"selector":"@e[type=minecraft:marker,tag=minigame_vote_selected2,limit=1]","click_event":  {"action":"run_command","command":"/trigger miniVoteTrigger set 2"}},{"text":"]","color":"gold","bold":true}]





##检测人数 > 2
#calc
execute as @a[scores={Playing=2}] run scoreboard players add minigame:data alive 1
#if
execute if score minigame:data alive matches 2.. unless score minigame:data miniGaming matches 1.. unless score minigame:data lobby_minus matches 1.. run function minigames:lobby_inv/trigger_items/effection/mini_minus_start
#reset
scoreboard players reset minigame:data alive


