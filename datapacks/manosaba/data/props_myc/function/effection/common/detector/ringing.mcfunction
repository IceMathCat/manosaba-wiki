##自调用组件 --检测时调用

#蜂鸣
execute as @a[scores={ready=1,dead=0,unemptySlotCount=1..}] at @s run playsound block.note_block.pling ambient @a ~ ~ ~ 1 2

#--
scoreboard players remove @a[scores={ready=1,dead=0,unemptySlotCount=1..}] unemptySlotCount 1

#自调用
execute if entity @a[scores={ready=1,dead=0,unemptySlotCount=1..}] run schedule function props_myc:effection/common/detector/ringing 5t