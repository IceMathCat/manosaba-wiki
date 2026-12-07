##self invoking (everytick)

#++
scoreboard players add @e[type=arrow,tag=hang_check] hangArrowCheckT 1

#arrow inground test
execute as @e[type=arrow,tag=hang_check,scores={hangArrowCheckT=6..10}] if predicate manosaba:arrow_inground run function manosaba:framework/players/witchprog/ultra_check/suicide/method/hang/hang_check_success

#checking failed
kill @e[type=arrow,tag=hang_check,scores={hangArrowCheckT=11}]

#self invoking
execute if entity @e[type=arrow,tag=hang_check] run schedule function manosaba:framework/players/witchprog/ultra_check/suicide/method/hang/hang_check_progress 1t