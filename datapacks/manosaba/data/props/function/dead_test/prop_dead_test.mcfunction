# 检测死亡
execute if score @s TarotLife matches 1.. run return run function props:dead_test/tarot/tarot with storage props:undead

# 确认死亡

function props:dead_test/doll/doll_main
execute if function props:dead_test/compass/check_compass at @s run function props:dead_test/compass/compass

return 1
