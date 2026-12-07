##scoreboards

scoreboard players set @a LastRopeUser 0
scoreboard players set @a RopeSound 0
scoreboard players set @a RopeMove 0
scoreboard players set @a Mirror 0
scoreboard players set @a TarotLife 0
tag @a remove candle_attack
tag @a remove CantMove
tag @a remove rope
tag @a remove tarot1
tag @a remove tarot2
tag @a remove tarot3
tag @a remove tarot4
tag @a remove tarot5
tag @a remove tarot6
tag @a remove tarot7
tag @a remove tarot8

scoreboard players set @a ScrollTimer 0
scoreboard players set @a ActivatedScrollTimer 0

kill @e[type=item,nbt={Item:{id:"minecraft:sugar",components:{"minecraft:item_model":"manosaba:activated_scroll"}}}]

function props:effection/common/scroll/scroll_particle

##schedules

##entities

kill @e[type=minecraft:marker,tag=landmine]
execute as @a run attribute @s minecraft:max_health base reset
kill @e[type=minecraft:armor_stand,tag=props_undead]
