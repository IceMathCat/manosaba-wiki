advancement revoke @s only props:doll
execute store result score @s PropsTime run time query gametime
execute if score @s PropsTime < @s DollUse run return fail
scoreboard players add @s PropsTime 100
execute store result score @s DollUse run scoreboard players get @s PropsTime
scoreboard players enable @a Doll
tellraw @s [{text:"我看见了……你的怨恨……？",bold:true,color:dark_purple,italic:true}]
tag @s add doll
execute as @a[scores={ready=1,num=1}] run tellraw @a[tag=doll] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［诅咒］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Doll set 1"}}]
execute as @a[scores={ready=1,num=2}] run tellraw @a[tag=doll] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［诅咒］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Doll set 2"}}]
execute as @a[scores={ready=1,num=3}] run tellraw @a[tag=doll] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［诅咒］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Doll set 3"}}]
execute as @a[scores={ready=1,num=4}] run tellraw @a[tag=doll] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［诅咒］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Doll set 4"}}]
execute as @a[scores={ready=1,num=5}] run tellraw @a[tag=doll] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［诅咒］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Doll set 5"}}]
execute as @a[scores={ready=1,num=6}] run tellraw @a[tag=doll] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［诅咒］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Doll set 6"}}]
execute as @a[scores={ready=1,num=7}] run tellraw @a[tag=doll] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［诅咒］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Doll set 7"}}]
execute as @a[scores={ready=1,num=8}] run tellraw @a[tag=doll] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［诅咒］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Doll set 8"}}]
execute as @a[scores={ready=1,num=9}] run tellraw @a[tag=doll] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［诅咒］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Doll set 9"}}]
execute as @a[scores={ready=1,num=10}] run tellraw @a[tag=doll] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［诅咒］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Doll set 10"}}]
execute as @a[scores={ready=1,num=11}] run tellraw @a[tag=doll] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［诅咒］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Doll set 11"}}]
execute as @a[scores={ready=1,num=12}] run tellraw @a[tag=doll] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［诅咒］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Doll set 12"}}]
execute as @a[scores={ready=1,num=13}] run tellraw @a[tag=doll] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［诅咒］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Doll set 13"}}]
execute as @a[scores={ready=1,num=14}] run tellraw @a[tag=doll] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［诅咒］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Doll set 14"}}]
execute as @a[scores={ready=1,num=15}] run tellraw @a[tag=doll] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［诅咒］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Doll set 15"}}]
execute as @a[scores={ready=1,num=16}] run tellraw @a[tag=doll] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［诅咒］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Doll set 16"}}]
execute as @a[scores={ready=1,num=17}] run tellraw @a[tag=doll] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［诅咒］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Doll set 17"}}]
execute as @a[scores={ready=1,num=18}] run tellraw @a[tag=doll] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［诅咒］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Doll set 18"}}]
execute as @a[scores={ready=1,num=19}] run tellraw @a[tag=doll] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［诅咒］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Doll set 19"}}]
execute as @a[scores={ready=1,num=20}] run tellraw @a[tag=doll] [{text:"* ",bold:true,color:white},{selector:"@s",color:gold,bold:true},"    ",{text:"［诅咒］",color:red,bold:true,underlined:true,click_event:{action:"run_command",command:"/trigger Doll set 20"}}]
tag @s remove doll
playsound minecraft:ambient.cave