#kill minus progress
schedule clear minigames:lobby_inv/trigger_items/effection/mini_minus_progress

#投票结果
function minigames:lobby_inv/trigger_items/effection/would_you_rather/vote_result



#storage gametype --需要已经分配好游戏序号
execute store result storage minigame:data num int 1.0 run scoreboard players get minigame:data minigameNum

#scoreboard
scoreboard players set minigame:data miniGaming 1

#init
function minigames:score_init
#reset
function minigames:minigame_reset

#func macro
function minigames:minigame_start_macro with storage minigame:data

#clear
execute as @a unless entity @s[scores={ready=1,dead=0}] unless entity @s[gamemode=creative] run clear @s
