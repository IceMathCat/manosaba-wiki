#anaNum++
scoreboard players add manosaba:data anaNum 1
#storage
execute store result storage manosaba:votecycle i int 1.0 run scoreboard players get manosaba:data anaNum
#effection-tellraw-macro
function manosaba:framework/tribunal/vote/vote_analysis/macro with storage manosaba:votecycle
#自调用
execute if score manosaba:data anaNum matches 1..19 run function manosaba:framework/tribunal/vote/vote_analysis/analysis_cycle