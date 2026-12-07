tag @s add anan_check
execute if entity @a[scores={ready=1,dead=0},tag=!anan_check,distance=..5] \
at @s run function plugins:effect/anan/anan_effect
tag @s remove anan_check
