

#text
tellraw @a [{text:"*  ",color:white,italic:false},{text:"存活玩家跳过环节投票数已超总数2/3，本环节将被跳过...",color:green,italic:false}]
#sound
execute as @a at @s run playsound entity.experience_orb.pickup ambient @s ~ ~ ~ 0.5 1.2


#effection
execute if score manosaba:data surveyT matches 3.. run scoreboard players set manosaba:data surveyT 3

execute if score manosaba:data discussT matches 35.. run scoreboard players set manosaba:data discussT 35

execute if score manosaba:data judgeT matches 35.. run scoreboard players set manosaba:data judgeT 35

execute if score manosaba:data debateT matches 10.. run scoreboard players set manosaba:data debateT 10
scoreboard players set manosaba:data judge2T 1
scoreboard players set manosaba:data organizeT 1
scoreboard players set manosaba:data inferT 1
scoreboard players set manosaba:data refuteT 1
scoreboard players set manosaba:data derivateT 1

#reset @a
scoreboard players set @a skip_vote 0
#reset stat.
scoreboard players set manosaba:data canSkip 0
#map replace
execute as @a[scores={ready=1,dead=0}] run function manosaba:interactive_props/regive/map