
#nearby person test
execute if entity @a[scores={ready=1,dead=0},distance=..18] unless entity @s run return run scoreboard players remove @s singleT 1

#score reset
scoreboard players set @s[scores={singleT=..-1}] singleT 0

#++
scoreboard players add @a[scores={ready=1,dead=0,isUltraTesting=1,singleT=0..9}] singleT 1

#>sound
execute if score @s singleT matches 2..4 run playsound entity.warden.heartbeat ambient @s ~ ~ ~ 0.5 0.7

execute if score @s singleT matches 5..7 run playsound entity.warden.heartbeat ambient @s ~ ~ ~ 0.75 0.7

execute if score @s singleT matches 8..10 run playsound entity.warden.heartbeat ambient @s ~ ~ ~ 1 0.7

#>effect
execute if score @s singleT matches 1..3 run effect give @s slowness 4 2 true

execute if score @s singleT matches 4.. run effect give @s slowness 4 255 true

execute if score @s singleT matches 4.. run effect give @s darkness 4 255 true

execute if score @s singleT matches 7.. run effect give @s blindness 4 255 true

