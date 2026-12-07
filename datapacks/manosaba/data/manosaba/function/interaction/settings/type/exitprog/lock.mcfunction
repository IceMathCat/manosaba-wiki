advancement revoke @s only manosaba:interaction/exitprog_lock

execute unless score @s isAdmin matches 1 run return run tellraw @s {"text":"仅管理员可调整该设置",color:"red"}

playsound minecraft:item.lodestone_compass.lock
data modify entity @n[distance=..16,type=text_display,tag=exitprog_lock_mod] text set value "🔓"
tag @n[distance=..16,type=interaction,tag=exitprog_lock] add exitprog_unlock
tag @n[distance=..16,type=interaction,tag=exitprog_lock] remove exitprog_lock
tellraw @s {"text":"已解锁",color:"green"}
