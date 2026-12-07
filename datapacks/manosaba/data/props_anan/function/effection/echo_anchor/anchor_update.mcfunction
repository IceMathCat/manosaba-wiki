# 获取当前锚点的 ID（通过实体选择器）
$execute if entity @s[tag=anchor_$(anchor_id)] run return 0

#给检测到的玩家添加临时标签
$tag @s add anchor_$(anchor_id)

# 获取玩家压力值（伪造或真实）存入 fake_pressure
$execute if score @s fake_pressure matches 0.. run scoreboard players operation @n[type=armor_stand,scores={anchor_id=$(anchor_id)}] fake_pressure = @s fake_pressure
$execute unless score @s fake_pressure matches 0.. run scoreboard players operation @n[type=armor_stand,scores={anchor_id=$(anchor_id)}] fake_pressure = @s witchProg
#判断
$execute as @n[type=armor_stand,scores={anchor_id=$(anchor_id)}] if score @s fake_pressure <= @s witchProg run return 0

#压力值及编号记录
$execute as @n[type=armor_stand,scores={anchor_id=$(anchor_id)}] run scoreboard players operation @s witchProg = @s fake_pressure
