execute store result score @s TarotRandom run random value 1..100

execute store result score @s TarotTime run time query gametime
scoreboard players add @s TarotTime 40

execute if score @s TarotRandom matches 1..20 run return run function props:effection/common/tarot/tarot_effection/tarot1
execute if score @s TarotRandom matches 21..40 run return run function props:effection/common/tarot/tarot_effection/tarot2
execute if score @s TarotRandom matches 41..45 run return run function props:effection/common/tarot/tarot_effection/tarot3
execute if score @s TarotRandom matches 46..50 run return run function props:effection/common/tarot/tarot_effection/tarot4
execute if score @s TarotRandom matches 51..58 run return run function props:effection/common/tarot/tarot_effection/tarot5
execute if score @s TarotRandom matches 59..63 run return run function props:effection/common/tarot/tarot_effection/tarot6
execute if score @s TarotRandom matches 64..83 run return run function props:effection/common/tarot/tarot_effection/tarot7
execute if score @s TarotRandom matches 84..100 run return run function props:effection/common/tarot/tarot_effection/tarot8
