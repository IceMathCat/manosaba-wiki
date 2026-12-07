#advancement reset
advancement revoke @s only props_myc:electric_grenade_warm

#condition
execute as @s[gamemode=adventure] unless items entity @s weapon.mainhand * run tag @s add eleRegive
execute as @s[gamemode=adventure] unless items entity @s weapon.mainhand * run return run schedule function props_myc:regive/common/electric_grenade/electric_grenade 1t

#score
scoreboard players set @s electric_grenadeSound 10
scoreboard players set @s electric_grenadeSoundT 10
scoreboard players set @s electric_grenadeT 50
#启用minus
function props_myc:effection/common/electric_grenade/grenade_minus_warm
function props_myc:effection/common/electric_grenade/grenade_warm_sound_minus
#声音
execute as @s at @s run playsound block.stone_button.click_on ambient @a ~ ~ ~ 0.5 0.75
execute as @s at @s run playsound ui.button.click ambient @a ~ ~ ~ 0.5 2
execute as @s at @s run playsound block.piston.contract ambient @a ~ ~ ~ 0.5 1.5
#tag +
tag @s add eleRegiveWarm
schedule function props_myc:regive/common/electric_grenade/electric_grenade_warm 1t