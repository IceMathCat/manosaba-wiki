#非正常食物效果抽奖（随机数） 腐肉，炖菜
execute if score @s TalentSort matches 5 run function talent:effection/5_ability_gourmet/bad_random
advancement revoke @s only talent:5_ability_gourmet/bad_eat
