#advancement reset
advancement revoke @s only minigames:g1/defend

##legal check
#failed
execute if score @s miniFailed matches 1 run return fail
#operation
execute if score @s g1Operation matches 1.. run return fail
#defend test
execute if score @s g1DefendCD matches 1.. run tellraw @s [{text:"*  ",color:white,italic:false},{text:"不可以连续两回合使用防御！",color:red,italic:true}]
execute if score @s g1DefendCD matches 1.. at @s run return run playsound manosaba:illegal ambient @s ~ ~ ~

##temp tag +
tag @s add g1Defend

##sound
execute as @s at @s run playsound entity.breeze.idle_air ambient @s ~ ~ ~ 0.5 0.5
execute as @s at @s run playsound block.beacon.activate ambient @s ~ ~ ~ 0.5 1.25

##text
tellraw @s [{text:"*  ",color:white,italic:false},{text:"你选择了防御，本回合将免疫所有伤害！",color:yellow,italic:true}]

##clear
clear @s

#operation
scoreboard players set @s g1DefendCD 2
scoreboard players set @s g1Operation 1
