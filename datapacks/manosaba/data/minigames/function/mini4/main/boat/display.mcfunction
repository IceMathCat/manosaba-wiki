# Copy boat-side display data onto the rider so title JSON can read a single executor.
execute on vehicle store result score $display_int g4Tmp run scoreboard players get @s g4DispInt
execute on vehicle store result score $display_frac g4Tmp run scoreboard players get @s g4DispFrac
execute on vehicle store result score $display_hp g4Tmp run scoreboard players get @s g4BoatHealth
scoreboard players operation @s g4DispInt = $display_int g4Tmp
scoreboard players operation @s g4DispFrac = $display_frac g4Tmp
scoreboard players operation @s g4BoatHealth = $display_hp g4Tmp
execute if score @s g4DispFrac matches 0..9 run function minigames:mini4/main/boat/display_pad
execute unless score @s g4DispFrac matches 0..9 run function minigames:mini4/main/boat/display_full
