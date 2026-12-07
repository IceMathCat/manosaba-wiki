advancement revoke @s only manosaba:interaction/remove_exitprog

execute if entity @n[type=interaction,tag=exitprog_lock] run return run tellraw @s {"text":"已锁定",color:"yellow"}

execute store result score #task:frame exit_factor run data get storage manosaba:data exit_addition
execute if score #task:frame exit_factor matches ..0 run return run tellraw @s {"text":"越狱进度加成系数已达下限"}

playsound ui.button.click
execute store result storage manosaba:data exit_addition short 1 run scoreboard players remove #task:frame exit_factor 3

execute if score #task:frame exit_factor matches ..0 run data modify entity @n[type=text_display,tag=remove_exitprog] text set value {"text":"◀",color:gray}
data modify entity @n[type=text_display,tag=add_exitprog] text set value {"text":"▶",color:white}

function manosaba:interaction/settings/type/exitprog/text_update with storage manosaba:data
