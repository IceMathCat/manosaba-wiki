tag @e[type=marker,tag=g2m2_marker] add g2m2_destroy
execute as @e[type=marker,tag=g2m2_marker] at @s run function minigames:mini2/main/mode_select/game2_block_disappear_marker
execute positioned 231 -8 1035.5 as @a[distance=0..100,scores={Playing=2,miniFailed=0}] at @s run summon marker ~ ~ ~ {Tags:["g2m2_marker"]}
schedule function minigames:mini2/main/mode_select/game2_block_disappear 3t