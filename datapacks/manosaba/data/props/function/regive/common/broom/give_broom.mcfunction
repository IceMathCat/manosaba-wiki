tag @s remove BroomUser
execute if score @s TempDamage matches 8.. run return run function props:regive/common/broom/broom_fall_apart
execute store result storage props:tempdamage damage int 1 run scoreboard players get @s TempDamage
function props:check_hand
execute if score @s CheckHand matches 0 run return fail
execute if score @s CheckHand matches 1 run return run function props:regive/common/broom/main_broom with storage props:tempdamage
execute if score @s CheckHand matches 2 run return run function props:regive/common/broom/off_broom with storage props:tempdamage
