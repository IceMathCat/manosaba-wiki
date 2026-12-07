# ceremonial bug double check
execute as @a store result score @s cereItemNumber run clear @s netherite_sword[item_model="manosaba:ceremonial_sword"] 0
execute as @a[scores={cereItemNumber=2..}] run clear @s netherite_sword[item_model="manosaba:ceremonial_sword"]
execute as @a[scores={cereItemNumber=1..}] unless predicate {condition:"minecraft:entity_properties",entity:"this",predicate:{slots:{hotbar.4:{items:"minecraft:netherite_sword",components:{"minecraft:item_model":"manosaba:ceremonial_sword"}}}}} run clear @s netherite_sword[item_model="manosaba:ceremonial_sword"]