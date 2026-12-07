# 添加隐身标签
tag @s add has_particle
# 给予隐身
effect give @s invisibility infinite 1 true
# 标记倒计时已完成
scoreboard players set @s unseen_timer -1
tellraw @s [{"text":"站定使你的存在感降低了","color":"yellow"}]

function talent:effection/17_ability_unseen/random



