# Seed previous position with the first sampled position so the first delta is zero.
execute store result score @s g4PrevX run data get entity @s Pos[0] 1000
execute store result score @s g4PrevY run data get entity @s Pos[1] 1000
execute store result score @s g4PrevZ run data get entity @s Pos[2] 1000

# Initialize persistent boat state.
scoreboard players set @s g4BoatSpeed 0
scoreboard players set @s g4BoatHealth 100
scoreboard players set @s g4OutControl 0
scoreboard players set @s g4GunGiven 0
scoreboard players set @s g4HitDamage 0
scoreboard players set @s g4SpeedRaw 0
scoreboard players set @s g4SpeedPrev1 0
scoreboard players set @s g4SpeedPrev2 0
scoreboard players set @s g4SpinYaw 0
scoreboard players set @s g4BoatInit -1

execute on passengers as @s[type=player] run function minigames:mini4/main/boat/display_zero
