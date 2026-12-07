#生成随机数
random value 1..100
execute store result score @s unseen_random run random value 1..100
#根据分数给予效果
execute if score @s TalentSort matches 17 if score @s unseen_random matches 1..30 run function talent:effection/17_ability_unseen/particle1
execute if score @s TalentSort matches 17 if score @s unseen_random matches 31..60 run function talent:effection/17_ability_unseen/particle2
execute if score @s TalentSort matches 17 if score @s unseen_random matches 61..90 run function talent:effection/17_ability_unseen/particle3
execute if score @s TalentSort matches 17 if score @s unseen_random matches 91..100 run function talent:effection/17_ability_unseen/break