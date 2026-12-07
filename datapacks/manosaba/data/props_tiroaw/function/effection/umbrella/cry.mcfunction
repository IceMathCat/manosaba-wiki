execute store result score @s general_random run random value 1..1000
execute if entity @s[scores={general_random=1}] run particle minecraft:falling_dripstone_water ^0.2 ^2.2 ^0.26
execute if entity @s[scores={general_random=2}] run particle minecraft:falling_dripstone_water ^-0.2 ^2.2 ^0.26