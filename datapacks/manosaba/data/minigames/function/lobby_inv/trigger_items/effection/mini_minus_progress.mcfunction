##自调用进程

#title
execute as @a[gamemode=!spectator] unless entity @s[scores={ready=1,dead=0}] run title @s actionbar [{text:"『悖演间憩』",color:"#FFCC00"},{text:"将于 ",color:green},{score:{name:"minigame:data",objective:"lobby_minus"},color:red},{text:"  秒后开始",color:green},]
#sound kaka
execute as @a[gamemode=!spectator] unless entity @s[scores={ready=1,dead=0}] at @s run playsound block.note_block.hat ambient @s ~ ~ ~ 1 0.9

#func start
execute if score minigame:data lobby_minus matches 1 run function minigames:minigame_start

#score --
scoreboard players remove minigame:data lobby_minus 1

#自调用
execute if score minigame:data lobby_minus matches 1.. unless score minigame:data miniGaming matches 1 run schedule function minigames:lobby_inv/trigger_items/effection/mini_minus_progress 1s