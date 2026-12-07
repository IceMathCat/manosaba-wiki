scoreboard players set manosaba:data alive 0
setblock 1000 45 999 air replace
setblock 1000 45 999 barrel replace
item replace block 1000 45 999 container.0 with barrier[item_name={"text":"He?ob??n?",color:dark_red}]

execute as @a[scores={ready=1,num=1..}] run function manosaba:game/logs/role_log/head_cast/cast_head

execute store result storage game:logs playerNum int 1 run scoreboard players get manosaba:data alive
schedule function manosaba:game/logs/role_log/name_record/name_macro 10t