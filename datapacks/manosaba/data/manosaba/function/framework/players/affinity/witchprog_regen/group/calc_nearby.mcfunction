##计算周围人数
#temp tag +
tag @s add personC_calc
#reset
scoreboard players set @s alive 0
#plus
execute as @a[scores={ready=1,dead=0},distance=..5] run scoreboard players add @a[tag=personC_calc] alive 1
#temp tag -
tag @s remove personC_calc