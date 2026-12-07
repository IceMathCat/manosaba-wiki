scoreboard players set @s CheckHand 0
execute if entity @s[nbt=!{SelectedItem:{}}] run return run scoreboard players set @s CheckHand 1
execute if entity @s[nbt=!{equipment:{offhand:{}}}] run return run scoreboard players set @s CheckHand 2
