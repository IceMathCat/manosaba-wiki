
scoreboard players remove @s ScrollPlayerTimer 1

execute if score @s ScrollPlayerTimer matches 1..8 run playsound minecraft:block.note_block.chime

execute if score @s ScrollPlayerTimer matches 8 run return run title @s title {text:"准备…",color:"#7DE5FC",bold:true}

execute if score @s ScrollPlayerTimer matches 7 run playsound minecraft:block.enchantment_table.use
execute if score @s ScrollPlayerTimer matches 7 run return run title @s title {text:"开始！",color:"#7DE5FC",bold:true}

execute if score @s ScrollPlayerTimer matches 6 run return run function props:effection/common/scroll/show_notecolor {num:1}
execute if score @s ScrollPlayerTimer matches 5 run return run function props:effection/common/scroll/show_notecolor {num:2}
execute if score @s ScrollPlayerTimer matches 4 run return run function props:effection/common/scroll/show_notecolor {num:3}
execute if score @s ScrollPlayerTimer matches 3 run return run function props:effection/common/scroll/show_notecolor {num:4}
execute if score @s ScrollPlayerTimer matches 2 run return run function props:effection/common/scroll/show_notecolor {num:5}
execute if score @s ScrollPlayerTimer matches 1 run return run function props:effection/common/scroll/show_notecolor {num:6}
execute if score @s ScrollPlayerTimer matches 0 run return run function props:effection/common/scroll/round_start with entity @s

