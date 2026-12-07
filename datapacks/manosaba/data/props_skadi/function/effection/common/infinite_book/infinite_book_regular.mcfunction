

execute if score @s witchProg matches 0..19 run tellraw @s [{"text":"*  书中描绘了一个童话般美好的世界，你的意志力大幅上升了","color":"#00ff00"}]
execute if score @s witchProg matches 0..19 run scoreboard players remove @s dwitchProg 5

execute if score @s witchProg matches 20..39 run tellraw @s [{"text":"*  你读到了一个跌宕起伏的悬疑故事，你的意志力上升了","color":"#a6ff00"}]
execute if score @s witchProg matches 20..39 run scoreboard players remove @s dwitchProg 2

execute if score @s witchProg matches 40..59 run tellraw @s [{"text":"*  书中的故事讲了一个让你声泪俱下的悲喜剧，你感到感慨，久久不能释怀","color":"#eeff00"}]

execute if score @s witchProg matches 60..79 run tellraw @s [{"text":"*  你从书中看到了无尽的战争，破碎的家庭，背叛，欺骗，痛苦，死亡，你的意志力降低了","color":"#ffae00"}]
execute if score @s witchProg matches 60..79 run scoreboard players add @s dwitchProg 2

execute if score @s witchProg matches 80.. run tellraw @s [{"text":"*  你读到了极致的混沌邪恶，无差别杀人魔，人吃人，酷刑，世界末日... 然后，你读到了魔女审判，和你自己... 你的意志力大幅降低了","color":"#ff0000"}]
execute if score @s witchProg matches 80.. run scoreboard players add @s dwitchProg 5