# Initial guess: sqrt(dist^2) ~= dist, scaled back down once.
scoreboard players operation @s g4Sqrt = @s g4Dist2
scoreboard players operation @s g4Sqrt /= $1000 g4Scale
execute unless score @s g4Sqrt matches 1.. run scoreboard players set @s g4Sqrt 1

# Four Newton iterations are a good balance between precision and cost.
function minigames:mini4/main/boat/sqrt/iter
function minigames:mini4/main/boat/sqrt/iter
function minigames:mini4/main/boat/sqrt/iter
function minigames:mini4/main/boat/sqrt/iter
