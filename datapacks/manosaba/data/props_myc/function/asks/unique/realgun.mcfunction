advancement revoke @s only props_myc:realgun
execute as @s at @s run playsound props:guntrigger ambient @a ~ ~ ~ 0.5

data modify storage props_myc:data UUID set from entity @s UUID
execute if items entity @s weapon.mainhand iron_ingot[item_model="manosaba:revolver"] run return run function props_myc:effection/unique/realgun/mainhand with storage props_myc:data
execute unless items entity @s weapon.mainhand iron_ingot[item_model="manosaba:revolver"] run return run function props_myc:effection/unique/realgun/offhand with storage props_myc:data
