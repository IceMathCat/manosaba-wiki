tag @s remove UseTarot
execute store result storage manosaba:tarot damage int 1 run scoreboard players get @s TarotDamage
function props:regive/common/tarot/give_tarot with storage manosaba:tarot
