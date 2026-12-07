##SINGLE TASK ASSIGN

#txt
tellraw @s [{text:"*  "},{text:"越来越多的负面情绪自你的心中涌现，去一个没有人的地方独自静静吧...",color:dark_purple,italic:true}]
tellraw @s [{text:"*  "},{text:"不能拖太久...",color:red,italic:true}]

#sound
execute at @s run playsound minecraft:block.note_block.bass ambient @s ~ ~ ~ 1.0 0.75

#ultra test stat
scoreboard players set @s isUltraTesting 1

#func single test
schedule function manosaba:framework/players/witchprog/ultra_check/goto_single_test 1t replace