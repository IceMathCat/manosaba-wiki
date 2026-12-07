# 确保 death_triggered 记分板存在
execute unless score #death_init tmp matches 1 run scoreboard objectives add death_triggered dummy
execute unless score #death_init tmp matches 1 run scoreboard players set #death_init tmp 1

# 检查玩家是否真的死亡（Health<=0 即为死亡，entity_hurt_player触发时玩家可能只是受伤）
execute store result score #health_check tmp run data get entity @s Health 1.0
execute if score #health_check tmp matches 1.. run return 0

# 防止同一死亡多次触发
execute if score @s death_triggered matches 1 run return 0
scoreboard players set @s death_triggered 1

# 执行同归于尽
function talent:effection/13_ability_soul_bond/on_death

# 玩家重生后自动重置标记（Health>0 说明已重生）
execute as @a[scores={death_triggered=1}] store result score #reset_check tmp run data get entity @s Health 1.0
execute as @a[scores={death_triggered=1}] if score #reset_check tmp matches 1.. run scoreboard players reset @s death_triggered