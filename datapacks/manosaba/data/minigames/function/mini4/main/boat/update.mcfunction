# Lazily initialize newly tagged boats.
execute unless score @s g4BoatInit matches 1.. run function minigames:mini4/main/boat/first_tick
execute if score @s g4BoatInit matches ..-1 run scoreboard players set @s g4BoatInit 1
execute unless score @s g4BoatInit matches 1.. run return 1

# Sample current position with a 1000x scale so scoreboards can carry decimal motion.
execute store result score @s g4PosX run data get entity @s Pos[0] 1000
execute store result score @s g4PosY run data get entity @s Pos[1] 1000
execute store result score @s g4PosZ run data get entity @s Pos[2] 1000

# Delta position over 1 tick is the boat's actual movement vector.
scoreboard players operation @s g4Dx = @s g4PosX
scoreboard players operation @s g4Dx -= @s g4PrevX
scoreboard players operation @s g4Dy = @s g4PosY
scoreboard players operation @s g4Dy -= @s g4PrevY
scoreboard players operation @s g4Dz = @s g4PosZ
scoreboard players operation @s g4Dz -= @s g4PrevZ

# Move the sampled position into the "previous tick" slots for the next run.
scoreboard players operation @s g4PrevX = @s g4PosX
scoreboard players operation @s g4PrevY = @s g4PosY
scoreboard players operation @s g4PrevZ = @s g4PosZ

# Absolute values are only used for the zero-speed fast path.
scoreboard players operation @s g4AbsX = @s g4Dx
execute if score @s g4AbsX matches ..-1 run scoreboard players operation @s g4AbsX *= $-1 g4Const
scoreboard players operation @s g4AbsY = @s g4Dy
execute if score @s g4AbsY matches ..-1 run scoreboard players operation @s g4AbsY *= $-1 g4Const
scoreboard players operation @s g4AbsZ = @s g4Dz
execute if score @s g4AbsZ matches ..-1 run scoreboard players operation @s g4AbsZ *= $-1 g4Const

# Fully stationary boats can skip the sqrt path and feed a 0 sample into the rolling average.
execute unless score @s g4AbsX matches 1.. unless score @s g4AbsY matches 1.. unless score @s g4AbsZ matches 1.. run scoreboard players set @s g4SpeedRaw 0
execute unless score @s g4AbsX matches 1.. unless score @s g4AbsY matches 1.. unless score @s g4AbsZ matches 1.. run function minigames:mini4/main/boat/finalize_speed

# Only run the heavier sqrt path when at least one component is non-zero.
execute if score @s g4AbsX matches 1.. run function minigames:mini4/main/boat/calc_speed
execute unless score @s g4AbsX matches 1.. if score @s g4AbsY matches 1.. run function minigames:mini4/main/boat/calc_speed
execute unless score @s g4AbsX matches 1.. unless score @s g4AbsY matches 1.. if score @s g4AbsZ matches 1.. run function minigames:mini4/main/boat/calc_speed

# Exhaust particles and rider engine sound are both speed-sensitive.
execute if score @s g4BoatSpeed matches 1.. run function minigames:mini4/main/boat/effects

#细雪即死判定
execute if block ~ ~ ~ powder_snow run function minigames:mini4/main/boat/destroy