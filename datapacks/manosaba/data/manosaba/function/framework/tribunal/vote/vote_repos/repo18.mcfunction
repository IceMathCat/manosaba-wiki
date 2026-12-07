#t-back
execute as @s run tellraw @s [{text:"* ",bold:true,color:white,underlined:false},{text:"你已票选玩家 ",color:yellow,bold:false,underlined:true},{selector:"@a[scores={num=18}]",color:gold,bold:false,underlined:false}]
#sound-back
execute as @s[scores={volume=3}] at @s run playsound manosaba:choice ambient @s ~ ~ ~ 0.6
execute as @s[scores={volume=2}] at @s run playsound manosaba:choice ambient @s ~ ~ ~ 0.4
execute as @s[scores={volume=1}] at @s run playsound manosaba:choice ambient @s ~ ~ ~ 0.2
#- → +
scoreboard players set @s vote 18
#enable
scoreboard players enable @s changevote
#票选死亡玩家提示
execute if entity @a[scores={num=18,ready=1,dead=1}] run tellraw @s [{text:"* ",color:white,bold:false,italic:false},{text:"您可能票选了一位已经死亡的玩家，建议您进行改票操作，否则您的投票将被视为无效票！",color:red,bold:false,italic:true}]
execute if entity @a[scores={num=18,ready=1,dead=1}] run playsound manosaba:illegal ambient @s ~ ~ ~ 1.0