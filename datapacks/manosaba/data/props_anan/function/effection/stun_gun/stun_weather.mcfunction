# === 湿度更新（每20tick调度） ===
# 所有 detect/tag/sanction 全部内联，零外部函数调用

scoreboard players operation @a weather.dprog_delta = @s dwitchProg
scoreboard players operation @a weather.dprog_delta -= @s weather.dprog_snap

execute as @a[scores={weather.dprog_delta=1..}] run scoreboard players operation @s weather.humidity += @s weather.dprog_delta

scoreboard players operation @a weather.dprog_snap = @s dwitchProg

scoreboard players remove @a[scores={weather.humidity=1..}] weather.humidity 1

execute as @a[scores={weather.interact=1..}] run scoreboard players operation @s weather.humidity += @s weather.interact
scoreboard players remove @a[scores={weather.interact=1..}] weather.interact 1

execute as @a[scores={weather.humidity=10..19}] run tag @s add weather.charged
execute as @a[scores={weather.humidity=20..29}] run tag @s add weather.drenched
execute as @a[scores={weather.humidity=30..}] run tag @s add weather.cursed

scoreboard players add #global weather.storm_timer_temp 1
execute if score #global weather.storm_timer_temp matches 60.. run scoreboard players set #global weather.storm_timer_temp 0

execute if score #global weather.storm_timer_temp matches 0 as @a[tag=weather.charged,tag=!weather.drenched,tag=!weather.cursed] if predicate props_anan:random_30 run effect give @s minecraft:weakness 200 0 true
execute if score #global weather.storm_timer_temp matches 0 as @a[tag=weather.charged,tag=!weather.drenched,tag=!weather.cursed] if predicate props_anan:random_30 if predicate props_anan:random_15 run effect give @s minecraft:slowness 100 0 true
execute if score #global weather.storm_timer_temp matches 0 as @a[tag=weather.charged,tag=!weather.drenched,tag=!weather.cursed] if predicate props_anan:random_30 if predicate props_anan:random_10 run effect give @s minecraft:blindness 40 0 true

execute if score #global weather.storm_timer_temp matches 0 as @a[tag=weather.drenched,tag=!weather.cursed] if predicate props_anan:random_20 run attribute @s minecraft:generic.attack_damage modifier add weather_damp -0.3 add_value
execute if score #global weather.storm_timer_temp matches 0 as @a[tag=weather.drenched,tag=!weather.cursed] if predicate props_anan:random_20 run effect give @s minecraft:mining_fatigue 200 0 true

execute if score #global weather.storm_timer_temp matches 0 as @a[tag=weather.cursed] run particle minecraft:ominous_spawning ~ ~1 ~ 0.5 1 0.5 0.05 20 force
execute if score #global weather.storm_timer_temp matches 0 as @a[tag=weather.cursed] run effect give @s minecraft:nausea 200 0 true
execute if score #global weather.storm_timer_temp matches 0 as @a[tag=weather.cursed] run effect give @s minecraft:darkness 100 0 true

scoreboard players set #global weather.storm_timer 0
