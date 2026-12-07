execute unless entity @s[nbt=!{equipment:{offhand:{}}}] run return run item replace entity @s weapon.offhand with air

execute store result storage task:punish num int 1 run data get entity @s Inventory[0].Slot
function tasks:task_frame/fail_punish/clear/clear with storage task:punish