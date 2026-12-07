# Mark this player as currently riding an enabled boat.
tag @s add g4_boat_rider
# Give every participating rider a stable unique id once.
execute unless score @s g4PlayerId matches 1.. run function minigames:mini4/main/boat/gun/assign_player_id
# Give the autocannon once. It is a spyglass for continuous use, but rendered as a loaded crossbow.
execute unless score @s g4GunGiven matches 1.. run give @s minecraft:ender_eye[custom_name=[{"text":"<","bold":true,"italic":false,"color":"red"},{"text":"<","bold":true,"italic":false,"color":"gold"},{"text":"机炮","bold":true,"italic":false,"color":"yellow"},{"text":">","bold":true,"italic":false,"color":"gold"},{"text":">","bold":true,"italic":false,"color":"red"}],lore=["",[{"text":"机炮放平，军事法庭","color":"white"}]],item_model="minecraft:fire_charge",custom_data={g4Gun:1b}] 1
execute unless score @s g4GunGiven matches 1.. run scoreboard players set @s g4GunGiven 1
execute if score @s g4Overheat matches 1.. run scoreboard players remove @s g4Overheat 1

#机炮读条
execute if data entity @s SelectedItem.components."minecraft:custom_data".g4Gun on vehicle unless score @s g4OutControl matches 1.. on passengers run function minigames:mini4/main/boat/gun/gun_heat