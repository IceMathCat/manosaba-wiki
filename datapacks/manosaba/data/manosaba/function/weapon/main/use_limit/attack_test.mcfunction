#advance
advancement revoke @s only manosaba:player_attack

#legal check
execute unless entity @s[scores={ready=1,dead=0}] run return fail
execute if entity @s[scores={ready=1,dead=0,role=2..}] run return fail

#dropProb roll
execute store result score @s weaponDropProb run random value 0..100
#dropProb compare
execute if score @s weaponDropProb >= @s witchProg run function manosaba:weapon/main/use_limit/weapon_drop