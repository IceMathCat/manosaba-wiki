# 倒计时进行中，减1
execute as @a[scores={TalentSort=8}] if score @s unobtrusive_timer matches 1.. run scoreboard players remove @a[scores={TalentSort=8}] unobtrusive_timer 1

# 倒计时归零时触发速度提升
execute as @a[scores={TalentSort=8}] if score @s unobtrusive_timer matches 0 run function talent:effection/8_ability_unobtrusive/buff