tag @s add rapier
execute if score @s rapierBackStepTimer matches 1.. run tag @s add rapier_lunge_check
tag @s remove rapier_lunge_valid
execute if items entity @s weapon.mainhand minecraft:netherite_sword[item_model="manosaba:rapier"] run schedule function props_skadi:regive/common/rapier/mainhand 1t
execute if items entity @s weapon.offhand minecraft:netherite_sword[item_model="manosaba:rapier"] run schedule function props_skadi:regive/common/rapier/offhand 1t
advancement revoke @s only props_skadi:rapier
execute store result score test rapierLungeCD run scoreboard players get @s rapierBackStepTimer
scoreboard players add @s rapierLungeCD 200

execute unless score @s rapierBackStepTimer matches 1.. run effect give @s resistance 1 4 false
execute unless score @s rapierBackStepTimer matches 1.. run effect give @s weakness 1 127 false
execute unless score @s rapierBackStepTimer matches 1.. run playsound minecraft:entity.iron_golem.repair player @s ~ ~ ~ 1 2
execute unless score @s rapierBackStepTimer matches 1.. run scoreboard players add @s rapierBlockTimer 21