execute as @a[scores={ready=1,dead=0}] store result score @s PropsTime run time query gametime
execute as @a[scores={ready=1,dead=0}] if score @s TarotTime = @s PropsTime run function props:effection/common/tarot/tarot_effection/tarot_effect
#execute as @a[scores={ready=1,dead=0}] if score @s UndeadCount = @s PropsTime run function props:dead_test/undead_effect

execute if entity @a[tag=CantMove] as @a[tag=CantMove] run scoreboard players remove @s RopeMove 1
execute as @a[scores={Doll=1..,ready=1,dead=0}] run function props:regive/common/doll/doll
execute as @a[scores={Book=1..,ready=1,dead=0}] run function props:regive/common/deathbook/deathbook
execute as @a[tag=!using_monitor,scores={ready=1,dead=0}] if items entity @s weapon.* minecraft:bell[minecraft:item_model="manosaba:katana"] at @s run function props:regive/common/katana/katana
execute as @a run function props:regive/common/lantern/lantern_damage

execute as @e[type=minecraft:item,nbt={OnGround:true,Item:{components:{"minecraft:item_model":"manosaba:landmine"}}}] at @s run function props:effection/common/landmine/summon_landmine
execute as @e[type=minecraft:marker,tag=landmine] at @s if entity @a[scores={ready=1,dead=0},distance=..1.5] run function props:effection/common/landmine/landmine_boom

execute as @e[type=item,tag=!savingbook,x=402,y=17,z=447,dx=6,dy=0,dz=6,nbt={Item:{id:"minecraft:written_book"}}] at @s run function props:effection/common/notebook/save_book

scoreboard players remove @a[scores={ready=1,dead=0}] ScrollTimer 1
scoreboard players remove @a[scores={ready=1,dead=0}] ActivatedScrollTimer 1
execute as @a[scores={ready=1,dead=0,ScrollTimer=0}] run function props:give/common/scroll/scroll
execute as @a[scores={ready=1,dead=0,ActivatedScrollTimer=0}] run function props:give/common/scroll/activated_scroll

execute as @e[type=item,tag=!activated_scroll,nbt={OnGround:true,Item:{id:"minecraft:sugar",components:{"minecraft:item_model":"manosaba:activated_scroll"}}}] \
at @s run function props:effection/common/scroll/summon_portal

execute as @a[scores={ready=1,dead=0},x=-1024,y=0,z=-1024,dx=31,dz=31,dy=100] at @s \
run function props:effection/common/scroll/game_color_check with entity @s

#传送到画中世界
execute as @e[type=item,tag=activated_scroll] at @s run execute as @a[scores={ready=1,dead=0},distance=..2] at @s run function props:effection/common/scroll/transport_scroll
execute as @e[type=item,tag=activated_scroll] at @s run tp @e[type=mannequin,distance=..2] -1007.9999 1 -1007.9999

