advancement revoke @s only props:conch
tag @s add conch_check
execute at @s run scoreboard players set @a[scores={ready=1,dead=0},tag=!conch_check,distance=..6] pluginAnanEffect 4
tag @s remove conch_check
