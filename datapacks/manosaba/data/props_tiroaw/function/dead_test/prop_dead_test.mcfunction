#monitor
execute if entity @s[tag=using_monitor] run function props_tiroaw:effection/prison_warden/close_monitor
#umbrella
execute if items entity @s container.* oxidized_copper_door[item_model="manosaba:decorated_umbrella"] run return run function props_tiroaw:asks/common/umbrella_protection/death with storage props:undead
execute if items entity @s weapon.offhand oxidized_copper_door[item_model="manosaba:decorated_umbrella"] run return run function props_tiroaw:asks/common/umbrella_protection/death with storage props:undead

return 1