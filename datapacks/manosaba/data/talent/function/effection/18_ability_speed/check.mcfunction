execute as @a if score @s TalentSort matches 18 if predicate talent:running_check run scoreboard players add @s running 1
execute as @a if score @s TalentSort matches 18 if predicate talent:running_check if score @s running matches 400.. run execute as @s at @s run playsound entity.breeze.slide player @a ~ ~ ~ 0.3 1
execute as @a if score @s TalentSort matches 18 if predicate talent:running_check run effect give @s hunger 1 50 true
execute as @a if score @s TalentSort matches 18 unless predicate talent:running_check run scoreboard players set @s running 0
execute as @a if score @s TalentSort matches 18 unless predicate talent:running_check run scoreboard players add @s resting 1

execute as @a if score @s TalentSort matches 18 if score @s resting matches 50.. run effect give @s saturation 1 1 true
execute as @a if score @s TalentSort matches 18 if score @s resting matches 51.. run scoreboard players set @s resting 0

execute as @a if score @s TalentSort matches 18 if score @s running matches ..100 run attribute @s movement_speed base set 0.11
execute as @a if score @s TalentSort matches 18 if score @s running matches ..100 run attribute @s attack_damage base set 0.5

execute as @a if score @s TalentSort matches 18 if score @s running matches 100..200 run attribute @s movement_speed base set 0.12
execute as @a if score @s TalentSort matches 18 if score @s running matches 100..200 run attribute @s attack_damage base set 1

execute as @a if score @s TalentSort matches 18 if score @s running matches 200..300 run attribute @s movement_speed base set 0.14
execute as @a if score @s TalentSort matches 18 if score @s running matches 200..300 run attribute @s attack_damage base set 1.5

execute as @a if score @s TalentSort matches 18 if score @s running matches 300..400 run attribute @s movement_speed base set 0.16
execute as @a if score @s TalentSort matches 18 if score @s running matches 300.. run attribute @s attack_damage base set 2.5

execute as @a if score @s TalentSort matches 18 if score @s running matches 400..500 run attribute @s movement_speed base set 0.18
execute as @a if score @s TalentSort matches 18 if score @s running matches 500.. run attribute @s movement_speed base set 0.2
schedule function talent:effection/18_ability_speed/check 1t replace