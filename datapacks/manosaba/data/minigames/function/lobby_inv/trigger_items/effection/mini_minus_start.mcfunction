#score init
scoreboard players set minigame:data lobby_minus 30

#type random
#execute if score minigame:data minigameNum matches 0 store result score minigame:data minigameNum run random value 2..4

#title
execute as @a unless entity @s[scores={ready=1,dead=0}] run title @s title ""
execute as @a unless entity @s[scores={ready=1,dead=0}] run title @s subtitle [{text:"本场",color:green},{text:"『悖演间憩』",color:"#FFCC00"},{text:"即将开始！",color:green}]

#sound
execute as @a unless entity @s[scores={ready=1,dead=0}] run playsound entity.experience_orb.pickup ambient @s ~ ~ ~ 1 0.8

#progress
function minigames:lobby_inv/trigger_items/effection/mini_minus_progress

