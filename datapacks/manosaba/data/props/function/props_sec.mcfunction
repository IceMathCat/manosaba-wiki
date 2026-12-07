forceload add -993 -1024 -1024 -993

scoreboard players remove @e[type=item,tag=activated_scroll] PortalTimer 1
execute as @e[type=item,tag=activated_scroll,scores={PortalTimer=0}] at @s run function props:effection/common/scroll/break_scroll


execute as @a[scores={ready=1,dead=0},x=-1024,y=0,z=-1024,dx=31,dz=31,dy=100] at @s \
run function props:effection/common/scroll/game_player_check

##自调用
execute if score manosaba:data Gaming matches 1 run schedule function props:props_sec 1s
