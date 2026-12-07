advancement revoke @s only manosaba:interaction/accomplice_num_lock

execute unless score @s isAdmin matches 1 run return run tellraw @s {"text":"仅管理员可调整该设置",color:"red"}

playsound minecraft:item.lodestone_compass.lock
data modify entity @n[distance=..16,type=text_display,tag=acommplice_num_lock_mod] text set value "🔓"
tag @n[distance=..16,type=interaction,tag=acommplice_num_lock] add acommplice_num_unlock
tag @n[distance=..16,type=interaction,tag=acommplice_num_lock] remove acommplice_num_lock
tellraw @s {"text":"已解锁",color:"green"}
