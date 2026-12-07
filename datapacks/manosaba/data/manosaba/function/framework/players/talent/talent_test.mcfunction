
# scoreboard players set @s talentProb 0
# execute store result score @s talentProb run random value 1..100
# execute as @s[scores={talentProb=76..100}] run function talent:main/give_talent