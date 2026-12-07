#dwitchProg =! 0

#majo lock to 0
execute as @a[scores={ready=1,dead=0,role=3}] unless score @s dwitchProg matches 0 run scoreboard players set @s dwitchProg 0
#plus
execute as @a[scores={ready=1,dead=0,dwitchProg=1..}] unless score @s role matches 3 run function manosaba:framework/players/always_title/wcpplus_title
#minus
execute as @a[scores={ready=1,dead=0,dwitchProg=..-1}] unless score @s role matches 3 run function manosaba:framework/players/always_title/wcpminus_title

# #recycle
# execute as @a unless score @s role matches 3 unless entity @s[scores={ready=1,dead=0,dwitchProg=0}] run schedule function manosaba:framework/players/always_title/wcp_operate 2t replace