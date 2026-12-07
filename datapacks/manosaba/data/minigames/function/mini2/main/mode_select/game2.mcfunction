#TNTRUN
#effect give @a[scores={Playing=2}] speed infinite 0 true
clone 306 -5 991 355 -5 1079 206 -9 991
title @a[scores={Playing=2}] title [{"text":"模式：","color":"gray"},{"text":"T","bold":true,"color":"red"},{"text":"N","bold":true,"color":"white"},{"text":"T","bold":true,"color":"red"},{"text":"RUN","color":"gold"}]
title @a[scores={Playing=2}] subtitle ["脚下的方块会在5s后",{"text":"持","bold":true,"color":"red"},{"text":"续","bold":true},{"text":"塌","bold":true,"color":"red"},{"text":"陷","bold":true},"，千万别",{"text":"停下来","color":"dark_red"},"！顺便收集点",{"text":"道具","color":"gold"},"整蛊别人！"]
schedule function minigames:mini2/main/mode_select/game2_block_disappear 5s
function minigames:mini2/main/mode_select/game2_loot_spawn