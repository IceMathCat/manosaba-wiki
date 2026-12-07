
tag @s add search
execute unless score @s posX matches ..0 at @s positioned ~ ~-0.5 ~ unless block ~0.1 ~ ~ air run return run summon snowball ~ ~ ~ {Motion:[0.01,0,0],Tags:[X],NoGravity:true}
execute unless score @s posX matches 0.. at @s positioned ~ ~-0.5 ~ unless block ~-0.1 ~ ~ air run return run summon snowball ~ ~ ~ {Motion:[-0.01,0,0],Tags:[X],NoGravity:true}
execute unless score @s posY matches ..0 at @s positioned ~ ~-0.5 ~ unless block ~ ~0.1 ~ air run return run summon snowball ~ ~ ~ {Motion:[0,0.01,0],Tags:[Y],NoGravity:true}
execute unless score @s posY matches 0.. at @s positioned ~ ~-0.5 ~ unless block ~ ~-0.1 ~ air run return run summon snowball ~ ~ ~ {Motion:[0,-0.01,0],Tags:[Y],NoGravity:true}
execute unless score @s posZ matches ..0 at @s positioned ~ ~-0.5 ~ unless block ~ ~ ~0.1 air run return run summon snowball ~ ~ ~ {Motion:[0,0,0.01],Tags:[Z],NoGravity:true}
execute unless score @s posZ matches 0.. at @s positioned ~ ~-0.5 ~ unless block ~ ~ ~-0.1 air run return run summon snowball ~ ~ ~ {Motion:[0,0,-0.01],Tags:[Z],NoGravity:true}
