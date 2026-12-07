advancement revoke @s only props_myc:357magnum

execute if items entity @s weapon.mainhand iron_ingot[item_model="manosaba:revolver"] run return run function props_myc:effection/common/357magnum/mainhand
execute if items entity @s weapon.offhand iron_ingot[item_model="manosaba:revolver"] run return run function props_myc:effection/common/357magnum/offhand

#default
tellraw @s {text:"仅可在主/副手持有枪械时进行装填",color:red,bold:true}
function props_myc:give/common/gold/357magnum/357magnum