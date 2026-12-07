# 防止循环
execute store result score #target_num tmp run scoreboard players get @s bind_trigger
scoreboard players set @s bind_trigger 0

# 验证目标序号有效性
execute unless score #target_num tmp matches 1..20 run return 0

# 获取自己的 num
execute store result score #self_num tmp run scoreboard players get @s num

# 禁止绑定自己
execute if score #target_num tmp = #self_num tmp run tellraw @s {"text":"不能绑定自己","color":"red"}
execute if score #target_num tmp = #self_num tmp run return 0

# 检查目标玩家是否在线
execute store result score #target_online tmp if entity @a if score @s num = #target_num tmp
execute unless score #target_online tmp matches 1 run tellraw @s {"text":"目标玩家不在线","color":"red"}
execute unless score #target_online tmp matches 1 run return 0

execute unless score @s bond_target matches 1.. run function talent:effection/13_ability_soul_bond/bind_logic

execute if score @s bond_target matches 1.. run tellraw @s {"text":"你已经绑定过了","color":"red"}