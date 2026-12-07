schedule function talent:effection/21_ability_careful/corpse_track 1s replace
execute as @a[scores={TalentSort=21,tracker_cd=0}] at @s if entity @e[distance=..5,tag=Corpse] run function talent:effection/21_ability_careful/track_success
execute as @a[scores={TalentSort=21,tracker_cd=0}] at @s if entity @e[distance=..5,type=item,nbt={Item:{id:"minecraft:amethyst_shard"}}] run function talent:effection/21_ability_careful/track_success
execute as @a[scores={TalentSort=21}] unless score @s tracker_cd matches ..0 run function talent:effection/21_ability_careful/track_cd
