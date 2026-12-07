# x_(n+1) = (x_n + N / x_n) / 2
scoreboard players operation @s g4Tmp = @s g4Dist2
scoreboard players operation @s g4Tmp /= @s g4Sqrt
scoreboard players operation @s g4Tmp += @s g4Sqrt
scoreboard players operation @s g4Tmp /= $2 g4Const
execute if score @s g4Tmp matches 1.. run scoreboard players operation @s g4Sqrt = @s g4Tmp
