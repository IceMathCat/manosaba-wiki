advancement revoke @s only manosaba:interaction/interaction_noah
execute if items entity @s weapon.mainhand minecraft:trial_key[custom_data={screwdriver:1}] if entity @e[type=interaction,nbt={data:{"manosaba:door_num":1}},tag=open] run return run function manosaba:interaction/door/noah_studio/close

execute if items entity @s weapon.mainhand minecraft:trial_key[custom_data={screwdriver:1}] unless entity @e[type=interaction,nbt={data:{"manosaba:door_num":1}},tag=open] run return run function manosaba:interaction/door/noah_studio/open

execute unless entity @e[type=interaction,nbt={data:{"manosaba:door_num":1}},tag=open] run return run tellraw @s {"text":"垃圾滑槽门被螺丝固定着，无法打开"}

execute as @s unless predicate manosaba:is_sneaking run return run tellraw @s {"text":"下蹲以穿过此门"}

tp @s 481 18 429.0
