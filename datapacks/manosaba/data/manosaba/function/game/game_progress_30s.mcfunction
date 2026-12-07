## every 30second progress

# #大厅玩家物品栏
# execute as @a unless entity @s[scores={ready=1,dead=0}] run function manosaba:framework/players/inventory/inv_noplaying

#线索道具永存
execute as @e[type=item,nbt={Item:{components:{"minecraft:custom_data":{surveyable:1b}}}}] run data merge entity @s {Age:-32768}

#常驻游戏结束判定
execute unless score manosaba:data judging matches 1 unless score manosaba:data surveyT matches 0 run function manosaba:game/game_end/game_end_detect

#清空掉线计数
scoreboard players set @a offlineC 0

#旁观者返回大厅激活
execute as @a[gamemode=spectator] run scoreboard players enable @s hub
execute as @a[gamemode=spectator] run title @s actionbar [{text:"输入  ",color:green},{text:"/trigger hub",color:yellow},{text:"  以返回游戏大厅",color:green}]

#自动debug
execute as @a[gamemode=adventure] unless score @s Playing matches 1..2 run function minigames:lobby_inv/trigger_items/item/miniready

#effect
effect give @a[scores={role=4}] regeneration infinite 1 true

##自调用
execute if score manosaba:data Gaming matches 1 run schedule function manosaba:game/game_progress_30s 30s