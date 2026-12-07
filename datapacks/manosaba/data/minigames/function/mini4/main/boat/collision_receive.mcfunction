# Damage = 0.5 * speed, where g4BoatSpeed is km/h * 100.
scoreboard players operation @s g4HitDamage = @e[type=#minigames:g4_boats,tag=g4_boat,tag=g4_self,limit=1,sort=nearest,distance=..3] g4BoatSpeed
scoreboard players operation @s g4HitDamage /= $200 g4Const

# Collision feedback at the impact point.
particle minecraft:block{block_state:"minecraft:oak_log"} ~ ~0.3 ~ 0.45 0.15 0.45 0.08 18 force
playsound minecraft:entity.wither.break_block master @a[distance=..24] ~ ~ ~ 0.9 1

# Lift the victim one block for impact readability.
tp @s ~ ~1 ~

# Apply damage. Dead boats are handled immediately instead of being clamped to 0.
scoreboard players operation @s g4BoatHealth -= @s g4HitDamage
execute if score @s g4BoatHealth matches ..0 run function minigames:mini4/main/boat/destroy

# Survivors enter the out-of-control state for 2 seconds = 40 ticks.
execute if score @s g4BoatHealth matches 1.. run scoreboard players set @s g4OutControl 40

execute if score @s g4BoatHealth matches 1.. on passengers as @s[type=player] run function minigames:mini4/main/boat/show_out_control
