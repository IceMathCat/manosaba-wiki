#生成随机数
random value 1..100
execute store result score @s gourmet_good run random value 1..100
#根据分数给予效果
execute if score @s TalentSort matches 5 if score @s gourmet_good matches 1..10 run function talent:effection/5_ability_gourmet/good_speed
execute if score @s TalentSort matches 5 if score @s gourmet_good matches 11..20 run function talent:effection/5_ability_gourmet/good_attack
execute if score @s TalentSort matches 5 if score @s gourmet_good matches 21..30 run function talent:effection/5_ability_gourmet/good_range

