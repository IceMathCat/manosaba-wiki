advancement revoke @s only manosaba:interaction/remove_acommplice

execute if entity @n[type=interaction,tag=acommplice_num_lock] run return run tellraw @s {"text":"已锁定",color:"yellow"}

execute store result score const alive run data get storage manosaba:data accomplice_per_player
execute if score const alive matches ..6 run return run tellraw @s {"text":"共犯数量已达到下限"}

playsound ui.button.click
execute store result storage manosaba:data accomplice_per_player short 1 run scoreboard players remove const alive 1

execute if score const alive matches ..6 run data modify entity @n[type=text_display,tag=remove_acommplice] text set value {"text":"◀",color:gray}
data modify entity @n[type=text_display,tag=add_acommplice] text set value {"text":"▶",color:white}

function manosaba:interaction/settings/type/accomplice_number/text_update with storage manosaba:data
