#advancement
advancement revoke @s only manosaba:skip
#legal check
execute if score manosaba:data canSkip matches 0 run return fail
execute if score manosaba:data voteT matches 1.. run return fail
#score
scoreboard players set @s skip_vote 1
#item replace
function manosaba:interactive_props/regive/unskip

#text
tellraw @a [{text:"*  ",color:white,italic:false},{selector:"@s",color:yellow,italic:false},{text:" 投票跳过该环节    ",color:green,italic:false},{text:"【查看投票情况】",color:red,bold:true,underlined:true,italic:true,click_event:{action:"run_command",command:"/trigger skipvote_list set 1"}}]
#sound
execute as @a at @s run playsound entity.experience_orb.pickup ambient @s ~ ~ ~ 0.5 1.2