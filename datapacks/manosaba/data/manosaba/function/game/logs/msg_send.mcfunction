##接收参数 $(msg)

#text
$execute as @a[scores={ready=1,dead=1..}] unless score @s Playing matches 0 run tellraw @s $(msg)
$tellraw @a[scores={Playing=0}] $(msg)
$tellraw @a[team=noclib] $(msg)

#sound
execute as @a[scores={ready=1,dead=1..}] at @s run playsound block.note_block.bass ambient @s ~ ~ ~ 0.5 1.5
execute as @a[scores={Playing=0}] at @s run playsound block.note_block.bass ambient @s ~ ~ ~ 0.5 1.5
execute as @a[team=noclib] at @s run playsound block.note_block.bass ambient @s ~ ~ ~ 0.5 1.5