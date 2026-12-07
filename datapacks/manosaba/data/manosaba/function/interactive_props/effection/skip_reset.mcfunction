#sound
execute as @a at @s run playsound entity.experience_orb.pickup ambient @s ~ ~ ~ 0.5 1.2
#score reset
scoreboard players set @a skip_vote 0
scoreboard players set @a skipvote_list 0
scoreboard players set manosaba:data canSkip 1
#temp reset
scoreboard players reset skip:alive alive
scoreboard players reset skip:alive_actual alive
scoreboard players reset skip:need alive
scoreboard players reset skip:voted alive

#trigger enable
scoreboard players enable @a[scores={ready=1,dead=0}] skipvote_list
#trigger reset
scoreboard players set @a skipvote_list 0

#prop replace
execute as @a[scores={ready=1,dead=0}] run function manosaba:interactive_props/regive/skip