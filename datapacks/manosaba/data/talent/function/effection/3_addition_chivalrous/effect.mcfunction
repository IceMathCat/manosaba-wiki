advancement revoke @s only talent:3_addition_chivalrous/bow_check
execute as @s if score @s bow matches 1.. run scoreboard players operation @s ArrowCount += @s bow
scoreboard players set @a[scores={bow=1..}] bow 0
execute as @s[scores={dead=0}] if score @s ArrowCount matches 1 run function talent:effection/3_addition_chivalrous/arrow1
execute as @s[scores={dead=0}] if score @s ArrowCount matches 2 run function talent:effection/3_addition_chivalrous/arrow2
execute as @s[scores={dead=0}] if score @s ArrowCount matches 3 run function talent:effection/3_addition_chivalrous/arrow3
execute as @s[scores={dead=0}] if score @s ArrowCount matches 4 run function talent:effection/3_addition_chivalrous/arrow4
execute as @s[scores={dead=0}] if score @s ArrowCount matches 5 run function talent:effection/3_addition_chivalrous/arrow5
scoreboard players set @a[scores={ArrowCount=5..}] ArrowCount 0