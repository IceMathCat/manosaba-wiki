#生成随机数
random value 1..100
execute store result score @s gourmet_bad run random value 1..100
#根据分数给予效果
execute if score @s TalentSort matches 5 if score @s gourmet_bad matches 1..5 run function talent:effection/5_ability_gourmet/bad_health
execute if score @s TalentSort matches 5 if score @s gourmet_bad matches 6..10 run function talent:effection/5_ability_gourmet/bad_decrease
execute if score @s TalentSort matches 5 if score @s gourmet_bad matches 11..55 run function talent:effection/5_ability_gourmet/bad_nausea
execute if score @s TalentSort matches 5 if score @s gourmet_bad matches 55.. run function talent:effection/5_ability_gourmet/bad_poison
