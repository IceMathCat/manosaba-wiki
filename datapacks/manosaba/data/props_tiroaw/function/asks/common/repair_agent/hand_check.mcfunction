advancement revoke @s only props_tiroaw:repair_agent

execute if items entity @s weapon.offhand minecraft:resin_clump[custom_data={repair_agent:1}] run return run \
execute if function props_tiroaw:effection/repair_agent/mainhand run function props_tiroaw:give/common/purple/repair_agent

execute unless items entity @s weapon.offhand minecraft:resin_clump[custom_data={repair_agent:1}] run return run \
execute if function props_tiroaw:effection/repair_agent/offhand run function props_tiroaw:give/common/purple/repair_agent