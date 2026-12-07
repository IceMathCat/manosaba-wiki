##接受参数 $(dmp1)

scoreboard players operation @s MP -= @s dMP

$scoreboard players add @s dMP $(dmp1)

scoreboard players set @s actionbar_block 10

title @s actionbar [{text:"○  ",color:"yellow"},{text:"魔力值不足，无法施法!",color:"red"},{text:"  ○",color:"yellow"}]

playsound manosaba:illegal ambient @s ~ ~ ~ 1 1