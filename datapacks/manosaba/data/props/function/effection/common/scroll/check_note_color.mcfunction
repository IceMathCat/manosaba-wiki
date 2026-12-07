#传入 {col}
scoreboard players add @s ScrollNoteCount 1
$execute if score @s ScrollNoteCount matches 1 at @s run function props:effection/common/scroll/check_color {col:$(col),num:1} 
$execute if score @s ScrollNoteCount matches 2 at @s run function props:effection/common/scroll/check_color {col:$(col),num:2} 
$execute if score @s ScrollNoteCount matches 3 at @s run function props:effection/common/scroll/check_color {col:$(col),num:3} 
$execute if score @s ScrollNoteCount matches 4 at @s run function props:effection/common/scroll/check_color {col:$(col),num:4} 
$execute if score @s ScrollNoteCount matches 5 at @s run function props:effection/common/scroll/check_color {col:$(col),num:5} 
$execute if score @s ScrollNoteCount matches 6 at @s run function props:effection/common/scroll/check_color {col:$(col),num:6} 
