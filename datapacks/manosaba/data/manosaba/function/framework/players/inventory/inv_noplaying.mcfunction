#return
execute if score minigame:data miniGaming matches 1 if score @s Playing matches 2 run return run advancement revoke @s only manosaba:inv_monitor

#clear
clear @s
#appearance
execute if entity @s[tag=appearance] run function appearance:appearance_frame/appearance_detect
#kill item
kill @e[type=item,nbt={Item:{components:{"minecraft:item_name":"noDrop"}}}]
##item
#spect
execute unless entity @s[scores={Playing=2}] run function lobby:trigger_items/item/spectator
#miniready
execute if score minigame:data miniGaming matches 0 if entity @s[scores={Playing=0..1}] run function minigames:lobby_inv/trigger_items/item/miniready
#miniunready
execute if score minigame:data miniGaming matches 0 if entity @s[scores={Playing=2}] run function minigames:lobby_inv/trigger_items/item/miniunready

#advance reset
advancement revoke @s only manosaba:inv_monitor