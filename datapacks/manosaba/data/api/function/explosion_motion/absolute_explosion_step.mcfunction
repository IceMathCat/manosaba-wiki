#爆炸抗性
attribute @s explosion_knockback_resistance base set 0.847


#储存游戏模式
execute if entity @s[type=player,gamemode=survival] run scoreboard players set @s apiPlayerGamemode 0
execute if entity @s[type=player,gamemode=creative] run scoreboard players set @s apiPlayerGamemode 1
execute if entity @s[type=player,gamemode=adventure] run scoreboard players set @s apiPlayerGamemode 2
execute if entity @s[type=player,gamemode=spectator] run scoreboard players set @s apiPlayerGamemode 3

#调创造，准备爆炸
execute as @s at @s run tp @s ~ ~10000 ~
execute if entity @s[type=player] run gamemode creative @s

#召唤末影水晶&引爆
execute as @s at @s anchored eyes run function api:explosion_motion/absolute_end_crystal_spawn with storage api_explosion_parameter

#声音清除
stopsound @s * minecraft:entity.generic.explode

#切回
execute as @s at @s run tp @s ~ ~-10000 ~
execute if entity @s[type=player,scores={apiPlayerGamemode=0}] run gamemode survival @s
execute if entity @s[type=player,scores={apiPlayerGamemode=2}] run gamemode adventure @s
execute if entity @s[type=player,scores={apiPlayerGamemode=3}] run gamemode spectator @s
attribute @s explosion_knockback_resistance base set 0

#function api:explosion_motion_local/check/start