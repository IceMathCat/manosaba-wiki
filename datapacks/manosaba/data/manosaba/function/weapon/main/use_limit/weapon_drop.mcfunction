
#text
tellraw @s [{text:"*  ",color:white,bold:false,italic:false},{text:"过于紧张，手中的武器不慎脱手了...",color:red,bold:false,italic:false}]
#sound
playsound block.note_block.bass ambient @s ~ ~ ~ 1 0.3
playsound entity.warden.heartbeat ambient @s ~ ~ ~ 1 0.8
#storage item
data modify storage weapon:data get.drop_item set from entity @s SelectedItem
#func macro
execute as @s at @s run function manosaba:weapon/main/use_limit/drop_item_summon with storage weapon:data get
#item air
item replace entity @s weapon.mainhand with air
#effect
effect give @s night_vision 2 0 true
effect give @s speed 1 1 true