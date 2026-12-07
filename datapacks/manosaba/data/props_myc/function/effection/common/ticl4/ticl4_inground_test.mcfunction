##自调用

#crush inground
execute as @e[type=arrow,tag=ticl4,predicate=manosaba:arrow_inground] at @s run function props_myc:effection/common/ticl4/ticl4_crush

#display in ground
execute as @e[type=item,tag=ticl4_display,predicate=manosaba:on_ground] at @s run function props_myc:effection/common/ticl4/ticl4_crush

#zdy
execute if entity @e[type=item,tag=ticl4_display] run schedule function props_myc:effection/common/ticl4/ticl4_inground_test 1t
