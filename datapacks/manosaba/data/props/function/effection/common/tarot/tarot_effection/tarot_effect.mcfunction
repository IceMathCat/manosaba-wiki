execute if entity @s[tag=tarot1] run effect give @s minecraft:invisibility 40 0 true
execute if entity @s[tag=tarot1] run return run tag @s remove tarot1

execute if entity @s[tag=tarot2a] run scoreboard players add @s dwitchProg 25
execute if entity @s[tag=tarot2a] run return run tag @s remove tarot2a

execute if entity @s[tag=tarot2b] run scoreboard players remove @s dwitchProg 25
execute if entity @s[tag=tarot2b] run return run tag @s remove tarot2b

execute if entity @s[tag=tarot3] run scoreboard players add @s MP 100
execute if entity @s[tag=tarot3] run return run tag @s remove tarot3

execute if entity @s[tag=tarot4] run scoreboard players remove @s MP 100
execute if entity @s[tag=tarot4] if score @s MP matches ..0 run scoreboard players set @s MP 0
execute if entity @s[tag=tarot4] run return run tag @s remove tarot4

execute if entity @s[tag=tarot5] run damage @s 30 starve
execute if entity @s[tag=tarot5] run return run tag @s remove tarot5

execute if entity @s[tag=tarot6] run scoreboard players add @s TarotLife 1
execute if entity @s[tag=tarot6] run return run tag @s remove tarot6

execute if entity @s[tag=tarot7] run effect give @s minecraft:glowing 40 0 true
execute if entity @s[tag=tarot7] run return run tag @s remove tarot7

execute if entity @s[tag=tarot8] run title @s title [\
    {text:"「",color:gray,bold:true,italic:true},\
    {text:"愚者",color:gray,bold:true,italic:true},\
    {text:"」",color:gray,bold:true,italic:true}\
]
execute if entity @s[tag=tarot8] run title @s subtitle [{text:"你被骗了",color:gray,bold:true,italic:true}]
execute if entity @s[tag=tarot8] run return run tag @s remove tarot8
