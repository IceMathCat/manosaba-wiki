##跳过条件检测 --由符合条件的进程持续调用

#temp reset
scoreboard players reset skip:voted alive

#get skipvote 1 count
execute as @a[scores={ready=1,dead=0,skip_vote=1}] run scoreboard players add skip:voted alive 1

#compare
execute if score skip:voted alive >= skip:need alive run function manosaba:interactive_props/effection/skip_act

