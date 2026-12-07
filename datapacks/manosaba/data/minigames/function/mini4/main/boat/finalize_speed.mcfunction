# Average the current sample with the previous two samples to smooth lag spikes.
scoreboard players operation @s g4BoatSpeed = @s g4SpeedRaw
scoreboard players operation @s g4BoatSpeed += @s g4SpeedPrev1
scoreboard players operation @s g4BoatSpeed += @s g4SpeedPrev2
scoreboard players operation @s g4BoatSpeed /= $3 g4Const

# Prepare the actionbar display fields from the smoothed speed value.
scoreboard players operation @s g4DispInt = @s g4BoatSpeed
scoreboard players operation @s g4DispInt /= $100 g4Const
scoreboard players operation @s g4DispFrac = @s g4BoatSpeed
scoreboard players operation @s g4DispFrac %= $100 g4Const

# Actionbar uses the averaged speed so the readout matches collision math.
execute on passengers as @s[type=player] run function minigames:mini4/main/boat/display

# Shift the raw samples after consuming them in the average.
scoreboard players operation @s g4SpeedPrev2 = @s g4SpeedPrev1
scoreboard players operation @s g4SpeedPrev1 = @s g4SpeedRaw
