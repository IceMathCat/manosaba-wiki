advancement revoke @s only props:pendant
scoreboard players add @s MP 100
scoreboard players add @s dwitchProg 10
tag @r[scores={ready=1,dead=0}] add pendant
tp @s @p[scores={ready=1,dead=0},tag=pendant]
tp @p[scores={ready=1,dead=0},tag=pendant] ~ ~ ~
tag @p[scores={ready=1,dead=0},tag=pendant] remove pendant
