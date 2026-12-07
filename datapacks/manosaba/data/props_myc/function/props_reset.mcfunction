##scoreboards
scoreboard players set @a cereT 0

#grenade
kill @e[type=item,tag=electric_grenade]
scoreboard players set @a electric_grenadeWarm 0
scoreboard players set @a electric_grenadeSound 0
scoreboard players set @a electric_grenadeSoundT 0
scoreboard players set @a electric_grenadeT 0
#detector
scoreboard players set @a unemptySlotCount 0
scoreboard players set @a detectorDamage 0
#nightmare
scoreboard players set @a nightmareChoose 0
execute as @a run trigger nightmareChoose set 0
scoreboard players set @a nightmareChoosing 0
scoreboard players set @a nightmared 0
#majo
scoreboard players set @a syringeMajoMinus 0
scoreboard players set manosaba:data isMajoMinusing 0
#shrink
scoreboard players set @a syringeShrinkMinus 0
scoreboard players set manosaba:data isShrinkMinusing 0

##schedules

#entities
kill @e[tag=bulletAP]
kill @e[type=arrow]