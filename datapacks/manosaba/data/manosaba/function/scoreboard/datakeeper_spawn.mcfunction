# #datakeeper生成
# execute unless entity @e[tag=data,type=armor_stand,name=datakeeper,limit=1] run forceload add 0 0
# execute unless entity @e[tag=data,type=armor_stand,name=datakeeper,limit=1] run summon armor_stand 0 20 0 {Tags:["data"],Invisible:true,Marker:true,CustomName:"datakeeper"}
# execute as @e[tag=data] run function manosaba:framework/reset/data_reset
# tellraw @a [{text:"[",color:gold},{text:" manosaba ",color:light_purple},{text:"] ",color:gold},{text:"failed to detect 'datakeeper' , now spawning...",color:red}]
# execute as @a at @s run playsound block.note_block.bass voice @s ~ ~ ~ 0.5 0.8
# execute at @a run playsound minecraft:entity.experience_orb.pickup voice @a ~ ~ ~ 0.5 1.1