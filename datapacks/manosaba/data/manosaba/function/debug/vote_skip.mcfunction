#legal check
execute if score manosaba:data canSkip matches 0 run return run tellraw @s {text:"操作不合法!",color:red}
scoreboard players set @a[scores={ready=1,dead=0}] skip_vote 1