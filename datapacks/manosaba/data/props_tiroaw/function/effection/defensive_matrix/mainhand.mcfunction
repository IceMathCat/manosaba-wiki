execute store result score @s power_point run data get entity @s SelectedItem.components."minecraft:damage"

execute if score @s power_point matches 600.. run return 0

execute store result storage props_tiroaw:data damage int 1 run scoreboard players add @s power_point 1
function props_tiroaw:regive/common/defensive_matrix/mainhand with storage props_tiroaw:data

tag @s add defenced
execute store result score @s last_using_time run time query gametime
schedule function props_tiroaw:effection/defensive_matrix/clear_test 1t replace

$execute unless entity @e[type=armor_stand,tag=$(num)] run return run function props_tiroaw:effection/defensive_matrix/activatied with storage props_tiroaw:data

$execute as @s positioned ^0.25 ^0.8 ^1 run tp @e[type=armor_stand,limit=1,tag=$(num),tag=left1] ~ ~ ~
$execute as @s positioned ^-0.25 ^0.8 ^1 run tp @e[type=armor_stand,limit=1,tag=$(num),tag=right1] ~ ~ ~
$execute as @s positioned ^0.75 ^0.8 ^1 run tp @e[type=armor_stand,limit=1,tag=$(num),tag=left2] ~ ~ ~
$execute as @s positioned ^-0.75 ^0.8 ^1 run tp @e[type=armor_stand,limit=1,tag=$(num),tag=right2] ~ ~ ~

