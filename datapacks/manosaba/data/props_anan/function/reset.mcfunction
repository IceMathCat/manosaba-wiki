scoreboard players set @a fake_pressure 0

kill @e[type=armor_stand,tag=anchor]

# === 电击枪重置 ===
scoreboard players set @a gun.cooldown 0
scoreboard players set #global gun.tick_timer 0
kill @e[type=arrow,tag=gun_projectile]

scoreboard players set @a weather.humidity 0
scoreboard players set @a weather.dprog_snap 0
scoreboard players set @a weather.dprog_delta 0
scoreboard players set @a weather.interact 0
scoreboard players set #global weather.storm_timer 0
scoreboard players set #global weather.storm_timer_temp 0
tag @a remove weather.charged
tag @a remove weather.drenched
tag @a remove weather.cursed
execute as @a run attribute @s minecraft:generic.attack_damage modifier remove weather_damp