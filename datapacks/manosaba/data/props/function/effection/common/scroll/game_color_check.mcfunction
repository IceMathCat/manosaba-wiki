#传入 entity @s
execute if score @s ScrollPlayerTimer matches 1.. run return 0

$execute if entity @e[type=interaction,tag=color1,nbt={attack:{player:$(UUID)}}] run function props:effection/common/scroll/check_note_color {col:1}
$execute as @e[type=interaction,tag=color1,nbt={attack:{player:$(UUID)}}] run data remove entity @s attack
$execute if entity @e[type=interaction,tag=color2,nbt={attack:{player:$(UUID)}}] run function props:effection/common/scroll/check_note_color {col:2}
$execute as @e[type=interaction,tag=color2,nbt={attack:{player:$(UUID)}}] run data remove entity @s attack
$execute if entity @e[type=interaction,tag=color3,nbt={attack:{player:$(UUID)}}] run function props:effection/common/scroll/check_note_color {col:3}
$execute as @e[type=interaction,tag=color3,nbt={attack:{player:$(UUID)}}] run data remove entity @s attack
$execute if entity @e[type=interaction,tag=color4,nbt={attack:{player:$(UUID)}}] run function props:effection/common/scroll/check_note_color {col:4}
$execute as @e[type=interaction,tag=color4,nbt={attack:{player:$(UUID)}}] run data remove entity @s attack
$execute if entity @e[type=interaction,tag=color5,nbt={attack:{player:$(UUID)}}] run function props:effection/common/scroll/check_note_color {col:5}
$execute as @e[type=interaction,tag=color5,nbt={attack:{player:$(UUID)}}] run data remove entity @s attack
$execute if entity @e[type=interaction,tag=color6,nbt={attack:{player:$(UUID)}}] run function props:effection/common/scroll/check_note_color {col:6}
$execute as @e[type=interaction,tag=color6,nbt={attack:{player:$(UUID)}}] run data remove entity @s attack
$execute if entity @e[type=interaction,tag=color7,nbt={attack:{player:$(UUID)}}] run function props:effection/common/scroll/check_note_color {col:7}
$execute as @e[type=interaction,tag=color7,nbt={attack:{player:$(UUID)}}] run data remove entity @s attack
$execute if entity @e[type=interaction,tag=color8,nbt={attack:{player:$(UUID)}}] run function props:effection/common/scroll/check_note_color {col:8}
$execute as @e[type=interaction,tag=color8,nbt={attack:{player:$(UUID)}}] run data remove entity @s attack

execute if score @s ScrollNoteCount matches 6.. run function props:effection/common/scroll/round_win
