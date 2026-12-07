scoreboard players remove @a[scores={fake_pressure=0..}] fake_pressure 1

# === 电击枪冷却递减 ===
scoreboard players remove @a[scores={gun.cooldown=1..}] gun.cooldown 1

scoreboard players add #global gun.tick_timer 1
execute if score #global gun.tick_timer matches 2.. run function props_anan:effection/stun_gun/stun_tick

scoreboard players add #global weather.storm_timer 1
execute if score #global weather.storm_timer matches 20.. run function props_anan:effection/stun_gun/stun_weather