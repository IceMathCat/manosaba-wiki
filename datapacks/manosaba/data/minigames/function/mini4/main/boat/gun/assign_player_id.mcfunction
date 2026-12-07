# Assign the current global id to this player, then advance the global counter.
scoreboard players operation @s g4PlayerId = $player_next g4PlayerId
scoreboard players add $player_next g4PlayerId 1
