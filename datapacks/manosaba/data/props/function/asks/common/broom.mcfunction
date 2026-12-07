advancement revoke @s only props:broom
tag @s add BroomUser
schedule function props:regive/common/broom/broom 1t
execute if items entity @s weapon.mainhand minecraft:bone run return run function props:asks/common/main_broom
execute if items entity @s weapon.offhand minecraft:bone run return run function props:asks/common/off_broom
