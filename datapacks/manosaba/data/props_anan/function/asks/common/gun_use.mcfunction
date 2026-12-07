# 审判之铳 - 使用处理
# 撤销进度以允许下次触发
advancement revoke @s only props_anan:gun_use

# 检查弹药
execute if score @s gun.ammo matches 0 run tellraw @s {"text":"审判之铳已损坏，无法使用……","color":"dark_gray"}
execute if score @s gun.ammo matches 0 run return 0

# 检查冷却
execute if score @s gun.cooldown matches 1.. run tellraw @s {"text":"审判之铳正在冷却中……","color":"gray"}
execute if score @s gun.cooldown matches 1.. run return 0

# 消耗弹药
scoreboard players remove @s gun.ammo 1

# 设置冷却（10tick = 0.5秒）
scoreboard players set @s gun.cooldown 10

# 将射出的箭矢标记为电击弹（移除伤害，不可拾取，添加追踪标签）
execute as @e[type=arrow,sort=nearest,limit=1,distance=..8] run data merge entity @s {Tags:["gun_projectile"],damage:0.0d,pickup:0b}