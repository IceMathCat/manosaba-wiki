#advance
advancement revoke @s only props_myc:nightmare_pendant

#legal check
execute if score @s nightmareChoosing matches 1 run return run function props_myc:effection/common/nightmare_pendant/fail_repos/in_status

execute unless entity @s[scores={ready=1,dead=0}] run return fail

#status -> 1
scoreboard players set @s nightmareChoosing 1

#sound
execute at @s run playsound block.glass.break ambient @a ~ ~ ~ 1 1.5
playsound entity.ghast.ambient ambient @s ~ ~ ~ 0.3 0.01

#text
tellraw @s [{text:"*  "},{text:"随着晶体的碎裂，这股力量仿佛进入了你的意识，它貌似在向你询问它该去往何处...",color:dark_purple,italic:true}]

#choose msg (status -> 2)
function props_myc:effection/common/nightmare_pendant/choose_msg

#开启选择进程
schedule function props_myc:effection/common/nightmare_pendant/choose_progress 1t replace