# g4Dist2 stores |delta|^2 with a 1000^2 scale.
scoreboard players operation @s g4Dist2 = @s g4Dx
scoreboard players operation @s g4Dist2 *= @s g4Dx
scoreboard players operation @s g4Tmp = @s g4Dy
scoreboard players operation @s g4Tmp *= @s g4Dy
scoreboard players operation @s g4Dist2 += @s g4Tmp
scoreboard players operation @s g4Tmp = @s g4Dz
scoreboard players operation @s g4Tmp *= @s g4Dz
scoreboard players operation @s g4Dist2 += @s g4Tmp

function minigames:mini4/main/boat/sqrt/init

# Convert sqrt result from m/tick * 1000 into km/h * 100.
# 1 m/tick = 72 km/h, so the scale factor is 72 / 1000 = 36 / 500 = 36 / 5 / 100.
scoreboard players operation @s g4SpeedRaw = @s g4Sqrt
scoreboard players operation @s g4SpeedRaw *= $36 g4Const
scoreboard players operation @s g4SpeedRaw /= $5 g4Const
function minigames:mini4/main/boat/finalize_speed
