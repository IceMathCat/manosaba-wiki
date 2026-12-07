execute if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{effects:{"minecraft:resistance":{amplifier:4}}}} run function props_skadi:give/unique/incorporeity/incorporeity
execute if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{effects:{"minecraft:resistance":{amplifier:4}}}} run tellraw @s {"text":"* 无敌时间内，你无法使用此道具！"}
execute if predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{effects:{"minecraft:resistance":{amplifier:4}}}} run return fail

scoreboard players set @s health_operation 0
scoreboard players set @s remove_health 0
function props_tiroaw:api/health_operation/health_operation {health:0}
scoreboard players set @s incorporeityStatus 1
playsound minecraft:block.bell.resonate player @a[scores={dead=0,ready=1}] ~ ~ ~ 1 0.8 1
playsound minecraft:block.portal.trigger player @a[scores={dead=0,ready=1}] ~ ~ ~ 0.2 1.6 0.2
effect give @s glowing 3 0 true
advancement revoke @s only props_skadi:incorporeity