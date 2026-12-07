execute store result score @s RopeUser run time query gametime
scoreboard players operation @s RopeUser -= @s RopeSound
execute if score @s RopeUser matches ..40 run return fail
execute store result score @s RopeSound run time query gametime
playsound props:belt
