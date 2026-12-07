tag @s add nnk_rifle
execute if items entity @s weapon.mainhand minecraft:gold_ingot[item_model="manosaba:nnk_rifle"] run schedule function props_skadi:regive/unique/nnk_rifle/mainhand 1t
execute if items entity @s weapon.offhand minecraft:gold_ingot[item_model="manosaba:nnk_rifle"] run schedule function props_skadi:regive/unique/nnk_rifle/offhand 1t
advancement revoke @s only props_skadi:nnk_rifle


execute unless score @s nnkRifleMagazine matches 0 run function props_skadi:effection/unique/nnk_rifle/nnk_fire
execute if score @s nnkRifleMagazine matches 0 run playsound minecraft:block.wooden_door.close player @s ~ ~ ~ 1 2
execute if score @s nnkRifleMagazine matches 0 run playsound minecraft:block.chest.locked player @s ~ ~ ~ 1 2



#function props_skadi:effection/unique/nnk_rifle/nnk_fire
function props_skadi:regive/unique/nnk_fire