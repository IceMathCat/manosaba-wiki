##遍历循环分配 --循环数 iTask

#iTask++
execute if score manosaba:data iTask matches 0..20 run scoreboard players add manosaba:data iTask 1

#存参-循环数
execute if score manosaba:data iTask matches 1..20 store result storage task:data num int 1.0 run scoreboard players get manosaba:data iTask

#传参调用
function tasks:private/privatetask_assign/privatetask_macro with storage task:data

#自调用
execute if score manosaba:data iTask matches 1..20 run schedule function tasks:private/privatetask_assign/privatetask_assign 1t