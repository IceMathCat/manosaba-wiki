
tellraw @s ["",{"text":"看起来，你我所见略同呢... ","color":"dark_red"},{"text":":)","italic":true,"color":"dark_red"},"\n",{"text":"那就让我，帮你一把吧","color":"dark_red"},"\n",{"text":"*  它竟自顾自为你整理了一份谋杀指南...？","color":"gray"},"\n",{"text":"武器获取进度上升","color":"green"}]
playsound minecraft:ambient.cave player @s ~ ~ ~ 1 2
scoreboard players add @s weaponCost 1
return 0