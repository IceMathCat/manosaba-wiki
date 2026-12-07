# 倒计时进行中，减1
execute as @a[scores={TalentSort=17},tag=has_particle] if score @s unseen_invisible matches 1.. run scoreboard players remove @s unseen_invisible 1

# 倒计时归零时触发粒子
execute as @a[scores={TalentSort=17},tag=has_particle] if score @s unseen_invisible matches 0 run function talent:effection/17_ability_unseen/particle

# 循环调度
schedule function talent:effection/17_ability_unseen/random 1s replace