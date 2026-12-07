execute if score @s g6mainhandCD matches 1.. run scoreboard players remove @s g6mainhandCD 1

execute if predicate minigames:g6/empty_magazine run title @s actionbar {"text":"需要弹药","color":"red","bold":true}