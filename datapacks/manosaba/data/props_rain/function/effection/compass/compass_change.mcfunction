advancement revoke @s only props_rain:compass_change
tag @s add compass
scoreboard players enable @s tracking
execute if items entity @s weapon.mainhand compass[item_model="minecraft:compass"] run schedule function props_rain:regive/common/compass_mainhand 2t replace
execute if items entity @s weapon.offhand compass[item_model="minecraft:compass"] run schedule function props_rain:regive/common/compass_offhand 2t replace
tellraw @s [{text:"选择你要追踪的目标……",color:aqua}]
execute as @a[scores={ready=1,dead=0,num=1}] run tellraw @a[tag=compass] [{text:"* ",bold:true,color:white,underlined:false},{selector:"@s",color:gold,bold:false,underlined:false,click_event:{action:"run_command",command:"/trigger tracking set 1"}}]

execute as @a[scores={ready=1,dead=0,num=2}] run tellraw @a[tag=compass] [{text:"* ",bold:true,color:white,underlined:false},{selector:"@s",color:gold,bold:false,underlined:false,click_event:{action:"run_command",command:"/trigger tracking set 2"}}]

execute as @a[scores={ready=1,dead=0,num=3}] run tellraw @a[tag=compass] [{text:"* ",bold:true,color:white,underlined:false},{selector:"@s",color:gold,bold:false,underlined:false,click_event:{action:"run_command",command:"/trigger tracking set 3"}}]

execute as @a[scores={ready=1,dead=0,num=4}] run tellraw @a[tag=compass] [{text:"* ",bold:true,color:white,underlined:false},{selector:"@s",color:gold,bold:false,underlined:false,click_event:{action:"run_command",command:"/trigger tracking set 4"}}]

execute as @a[scores={ready=1,dead=0,num=5}] run tellraw @a[tag=compass] [{text:"* ",bold:true,color:white,underlined:false},{selector:"@s",color:gold,bold:false,underlined:false,click_event:{action:"run_command",command:"/trigger tracking set 5"}}]

execute as @a[scores={ready=1,dead=0,num=6}] run tellraw @a[tag=compass] [{text:"* ",bold:true,color:white,underlined:false},{selector:"@s",color:gold,bold:false,underlined:false,click_event:{action:"run_command",command:"/trigger tracking set 6"}}]

execute as @a[scores={ready=1,dead=0,num=7}] run tellraw @a[tag=compass] [{text:"* ",bold:true,color:white,underlined:false},{selector:"@s",color:gold,bold:false,underlined:false,click_event:{action:"run_command",command:"/trigger tracking set 7"}}]

execute as @a[scores={ready=1,dead=0,num=8}] run tellraw @a[tag=compass] [{text:"* ",bold:true,color:white,underlined:false},{selector:"@s",color:gold,bold:false,underlined:false,click_event:{action:"run_command",command:"/trigger tracking set 8"}}]

execute as @a[scores={ready=1,dead=0,num=9}] run tellraw @a[tag=compass] [{text:"* ",bold:true,color:white,underlined:false},{selector:"@s",color:gold,bold:false,underlined:false,click_event:{action:"run_command",command:"/trigger tracking set 9"}}]

execute as @a[scores={ready=1,dead=0,num=10}] run tellraw @a[tag=compass] [{text:"* ",bold:true,color:white,underlined:false},{selector:"@s",color:gold,bold:false,underlined:false,click_event:{action:"run_command",command:"/trigger tracking set 10"}}]

execute as @a[scores={ready=1,dead=0,num=11}] run tellraw @a[tag=compass] [{text:"* ",bold:true,color:white,underlined:false},{selector:"@s",color:gold,bold:false,underlined:false,click_event:{action:"run_command",command:"/trigger tracking set 11"}}]

execute as @a[scores={ready=1,dead=0,num=12}] run tellraw @a[tag=compass] [{text:"* ",bold:true,color:white,underlined:false},{selector:"@s",color:gold,bold:false,underlined:false,click_event:{action:"run_command",command:"/trigger tracking set 12"}}]

execute as @a[scores={ready=1,dead=0,num=13}] run tellraw @a[tag=compass] [{text:"* ",bold:true,color:white,underlined:false},{selector:"@s",color:gold,bold:false,underlined:false,click_event:{action:"run_command",command:"/trigger tracking set 13"}}]

execute as @a[scores={ready=1,dead=0,num=14}] run tellraw @a[tag=compass] [{text:"* ",bold:true,color:white,underlined:false},{selector:"@s",color:gold,bold:false,underlined:false,click_event:{action:"run_command",command:"/trigger tracking set 14"}}]

execute as @a[scores={ready=1,dead=0,num=15}] run tellraw @a[tag=compass] [{text:"* ",bold:true,color:white,underlined:false},{selector:"@s",color:gold,bold:false,underlined:false,click_event:{action:"run_command",command:"/trigger tracking set 15"}}]

execute as @a[scores={ready=1,dead=0,num=16}] run tellraw @a[tag=compass] [{text:"* ",bold:true,color:white,underlined:false},{selector:"@s",color:gold,bold:false,underlined:false,click_event:{action:"run_command",command:"/trigger tracking set 16"}}]

execute as @a[scores={ready=1,dead=0,num=17}] run tellraw @a[tag=compass] [{text:"* ",bold:true,color:white,underlined:false},{selector:"@s",color:gold,bold:false,underlined:false,click_event:{action:"run_command",command:"/trigger tracking set 17"}}]

execute as @a[scores={ready=1,dead=0,num=18}] run tellraw @a[tag=compass] [{text:"* ",bold:true,color:white,underlined:false},{selector:"@s",color:gold,bold:false,underlined:false,click_event:{action:"run_command",command:"/trigger tracking set 18"}}]

execute as @a[scores={ready=1,dead=0,num=19}] run tellraw @a[tag=compass] [{text:"* ",bold:true,color:white,underlined:false},{selector:"@s",color:gold,bold:false,underlined:false,click_event:{action:"run_command",command:"/trigger tracking set 19"}}]

execute as @a[scores={ready=1,dead=0,num=20}] run tellraw @a[tag=compass] [{text:"* ",bold:true,color:white,underlined:false},{selector:"@s",color:gold,bold:false,underlined:false,click_event:{action:"run_command",command:"/trigger tracking set 20"}}]

schedule function props_rain:effection/compass/compass_end 10t replace