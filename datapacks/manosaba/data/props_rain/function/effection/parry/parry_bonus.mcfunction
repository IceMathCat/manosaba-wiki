execute as @a[scores={TalentSort=1}] run effect give @s speed 3 1
effect give @s slowness 1 255 true
effect give @s weakness 1 100 true
effect give @s blindness 1 1 true
effect give @s minecraft:mining_fatigue 1 5 true
execute if items entity @s weapon.mainhand *[weapon] run function props_rain:effection/parry/parry_knockoff