
tellraw @s ["",{"text":"我分析了你的处境和行为并得出结论：你在一个月后的存活率约为3.1e-4\n同时你会承受难以想象的痛苦，所以我觉得杀...","color":"red"},"\n",{"text":"*  你吓得赶紧关掉了它，再使用一定有相当不好的事情发生","color":"gray"}]
playsound minecraft:ambient.cave player @s ~ ~ ~ 1 2
scoreboard players add @s dwitchProg 15
return 0