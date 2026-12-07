#advancement reset
advancement revoke @s only minigames:g1/accumulate

##legal check
#failed
execute if score @s miniFailed matches 1 run return fail
#operation
execute if score @s g1Operation matches 1.. run return fail
#>4
execute if score @s g1Accumulate matches 4 run playsound manosaba:illegal ambient @s ~ ~ ~ 1
execute if score @s g1Accumulate matches 4 run return run tellraw @s [{text:"*  ",color:white,italic:false},{text:"『集』可积攒的攻击层数已满，请进行其它操作！",color:red,italic:true}]

##accumulate
scoreboard players add @s g1Accumulate 1

##sound
execute as @s at @s run playsound entity.breeze.idle_air ambient @s ~ ~ ~ 0.5 0.5
execute as @s at @s run playsound block.beacon.activate ambient @s ~ ~ ~ 0.5 1.25

##text
tellraw @s [{text:"*  ",color:white,italic:false},{text:"已成功积攒一层攻击层数，当前为  ",color:green,italic:true},{score:{name:"@s",objective:"g1Accumulate"},color:red,italic:true}]

##clear
clear @s

#operation
scoreboard players set @s g1Operation 1
