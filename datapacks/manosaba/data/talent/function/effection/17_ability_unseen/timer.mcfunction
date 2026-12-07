# 倒计时进行中，减1
execute as @a[scores={TalentSort=17}] if score @s unseen_timer matches 1.. run scoreboard players remove @a[scores={TalentSort=17}] unseen_timer 1

# 倒计时归零时触发隐身
execute as @a[scores={TalentSort=17}] if score @s unseen_timer matches 0 run function talent:effection/17_ability_unseen/buff