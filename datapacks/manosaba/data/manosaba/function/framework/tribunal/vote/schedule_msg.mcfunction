
execute as @a[scores={ready=1,dead=0}] run function manosaba:framework/tribunal/vote/vote_action_msg

#弃票
tellraw @a[scores={ready=1,dead=0}] [{text:"* ",bold:true,color:white,underlined:false},{text:"[弃票]",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger vote set -21"}},{text:"    ",bold:false,underlined:false},{text:"[改票]",color:green,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger changevote set -1"}}]

#sound
execute as @a[scores={ready=1,dead=0}] at @s run playsound entity.experience_orb.pickup ambient @s ~ ~ ~ 0.3 0.2