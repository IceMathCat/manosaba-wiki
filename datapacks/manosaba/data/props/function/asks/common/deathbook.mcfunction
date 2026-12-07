advancement revoke @s only props:deathbook

execute store result score @s PropsTime run time query gametime
execute if score @s PropsTime < @s BookUse run return fail
scoreboard players add @s PropsTime 100
execute store result score @s BookUse run scoreboard players get @s PropsTime
scoreboard players enable @a Book
tellraw @s [\
    {text:"你……想写下",bold:true,color:dark_red,italic:true},\
    {text:"谁的名字",bold:true,color:dark_red,bold:true,italic:true,underlined:true},\
    {text:"？",bold:true,color:dark_red,underlined:false,italic:true}\
]
tag @s add book
execute as @a[scores={ready=1,num=1}] run tellraw @a[tag=book] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［杀死］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Book set 1"}}]
execute as @a[scores={ready=1,num=2}] run tellraw @a[tag=book] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［杀死］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Book set 2"}}]
execute as @a[scores={ready=1,num=3}] run tellraw @a[tag=book] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［杀死］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Book set 3"}}]
execute as @a[scores={ready=1,num=4}] run tellraw @a[tag=book] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［杀死］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Book set 4"}}]
execute as @a[scores={ready=1,num=5}] run tellraw @a[tag=book] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［杀死］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Book set 5"}}]
execute as @a[scores={ready=1,num=6}] run tellraw @a[tag=book] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［杀死］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Book set 6"}}]
execute as @a[scores={ready=1,num=7}] run tellraw @a[tag=book] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［杀死］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Book set 7"}}]
execute as @a[scores={ready=1,num=8}] run tellraw @a[tag=book] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［杀死］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Book set 8"}}]
execute as @a[scores={ready=1,num=9}] run tellraw @a[tag=book] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［杀死］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Book set 9"}}]
execute as @a[scores={ready=1,num=10}] run tellraw @a[tag=book] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［杀死］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Book set 10"}}]
execute as @a[scores={ready=1,num=11}] run tellraw @a[tag=book] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［杀死］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Book set 11"}}]
execute as @a[scores={ready=1,num=12}] run tellraw @a[tag=book] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［杀死］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Book set 12"}}]
execute as @a[scores={ready=1,num=13}] run tellraw @a[tag=book] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［杀死］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Book set 13"}}]
execute as @a[scores={ready=1,num=14}] run tellraw @a[tag=book] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［杀死］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Book set 14"}}]
execute as @a[scores={ready=1,num=15}] run tellraw @a[tag=book] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［杀死］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Book set 15"}}]
execute as @a[scores={ready=1,num=16}] run tellraw @a[tag=book] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［杀死］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Book set 16"}}]
execute as @a[scores={ready=1,num=17}] run tellraw @a[tag=book] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［杀死］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Book set 17"}}]
execute as @a[scores={ready=1,num=18}] run tellraw @a[tag=book] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［杀死］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Book set 18"}}]
execute as @a[scores={ready=1,num=19}] run tellraw @a[tag=book] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［杀死］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Book set 19"}}]
execute as @a[scores={ready=1,num=20}] run tellraw @a[tag=book] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［杀死］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Book set 20"}}]
tag @s remove book
playsound minecraft:ambient.cave
