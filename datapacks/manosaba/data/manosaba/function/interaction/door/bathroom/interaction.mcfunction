
advancement revoke @s only manosaba:interaction/bathroom
execute if items entity @s weapon.mainhand minecraft:trial_key[custom_data={screwdriver:1}] if entity @e[type=interaction,nbt={data:{"manosaba:door_num":2}},tag=open] run return run function manosaba:interaction/door/bathroom/close

execute if items entity @s weapon.mainhand minecraft:trial_key[custom_data={screwdriver:1}] unless entity @e[type=interaction,nbt={data:{"manosaba:door_num":2}},tag=open] run return run function manosaba:interaction/door/bathroom/open

execute unless entity @e[type=interaction,nbt={data:{"manosaba:door_num":2}},tag=open] run return run tellraw @s {"text":"垃圾滑槽门被螺丝固定着，无法打开"}
