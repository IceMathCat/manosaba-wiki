#advancement
advancement revoke @s only manosaba:unskip
#legal check
execute if score manosaba:data canSkip matches 0 run return fail
execute if score manosaba:data voteT matches 1.. run return fail
#score
scoreboard players set @s skip_vote 0
#item replace
function manosaba:interactive_props/regive/skip

#text
tellraw @a [{text:"*  ",color:white,italic:false},{selector:"@s",color:yellow,italic:false},{text:" 撤回了跳过环节投票",color:red,italic:false}]
#sound
execute as @a at @s run playsound entity.experience_orb.pickup ambient @s ~ ~ ~ 0.5 0.5