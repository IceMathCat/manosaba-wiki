advancement revoke @s only manosaba:profile
#execute if score manosaba:data judging matches 0 run return 0

scoreboard players enable @s profile
execute store result score @s alive run data get storage game:logs playerNum

function manosaba:interactive_props/effection/profile/tellraw with storage game:player.1
execute if score @s alive matches 2.. run function manosaba:interactive_props/effection/profile/tellraw with storage game:player.2
execute if score @s alive matches 3.. run function manosaba:interactive_props/effection/profile/tellraw with storage game:player.3
execute if score @s alive matches 4.. run function manosaba:interactive_props/effection/profile/tellraw with storage game:player.4
execute if score @s alive matches 5.. run function manosaba:interactive_props/effection/profile/tellraw with storage game:player.5
execute if score @s alive matches 6.. run function manosaba:interactive_props/effection/profile/tellraw with storage game:player.6
execute if score @s alive matches 7.. run function manosaba:interactive_props/effection/profile/tellraw with storage game:player.7
execute if score @s alive matches 8.. run function manosaba:interactive_props/effection/profile/tellraw with storage game:player.8
execute if score @s alive matches 9.. run function manosaba:interactive_props/effection/profile/tellraw with storage game:player.9
execute if score @s alive matches 10.. run function manosaba:interactive_props/effection/profile/tellraw with storage game:player.10
execute if score @s alive matches 11.. run function manosaba:interactive_props/effection/profile/tellraw with storage game:player.11
execute if score @s alive matches 12.. run function manosaba:interactive_props/effection/profile/tellraw with storage game:player.12
execute if score @s alive matches 13.. run function manosaba:interactive_props/effection/profile/tellraw with storage game:player.13
execute if score @s alive matches 14.. run function manosaba:interactive_props/effection/profile/tellraw with storage game:player.14
execute if score @s alive matches 15.. run function manosaba:interactive_props/effection/profile/tellraw with storage game:player.15
execute if score @s alive matches 16.. run function manosaba:interactive_props/effection/profile/tellraw with storage game:player.16
execute if score @s alive matches 17.. run function manosaba:interactive_props/effection/profile/tellraw with storage game:player.17
execute if score @s alive matches 18.. run function manosaba:interactive_props/effection/profile/tellraw with storage game:player.18
execute if score @s alive matches 19.. run function manosaba:interactive_props/effection/profile/tellraw with storage game:player.19
execute if score @s alive matches 20.. run function manosaba:interactive_props/effection/profile/tellraw with storage game:player.20
