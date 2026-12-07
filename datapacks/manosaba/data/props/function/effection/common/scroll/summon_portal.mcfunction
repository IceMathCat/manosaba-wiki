forceload add ~ ~

data modify entity @s PickupDelay set value 32767
data modify entity @s Age set value -32768
data modify entity @s NoGravity set value true
data modify entity @s Glowing set value true
execute store result storage props:motion size double 0.001 run random value 20..40
function props:effection/common/scroll/give_motion with storage props:motion

playsound minecraft:block.beacon.power_select master @a ~ ~ ~ 2

tag @s add activated_scroll
scoreboard players set @s PortalTimer 120
