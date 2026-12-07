#storage talentsort
execute store result storage talent:data get.sort int 1.0 run scoreboard players get @s TalentSort

#macro func
function talent:api/descript/send/talent_msg1_macro with storage talent:data get

#sound
execute at @s run playsound block.note_block.pling ambient @s ~ ~ ~ 1 1.5