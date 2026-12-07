execute as @a at @a if score @s TalentSort matches 23 run playsound ambient.cave player @s ~ ~ ~
execute as @a at @a unless score @s TalentSort matches 23 if score @s scatter matches 1.. run playsound entity.ghast.ambient player @s ~ ~ ~
execute as @a at @a if score @s TalentSort matches 23 run effect give @s invisibility 1 0 true
execute as @a at @a if score @s TalentSort matches 23 run effect give @s blindness 2 0 true
execute as @a at @a if score @s TalentSort matches 23 run effect give @s slowness 1 2 true
execute as @a at @a unless score @s TalentSort matches 23 if score @s scatter matches 1.. run damage @s 2
execute as @a at @a unless score @s TalentSort matches 23 if score @s scatter matches 1.. run effect give @s blindness 5 0 true
execute as @a at @a unless score @s TalentSort matches 23 if score @s scatter matches 1.. run effect give @s slowness 5 3 true
scoreboard players set @s hallucination 180