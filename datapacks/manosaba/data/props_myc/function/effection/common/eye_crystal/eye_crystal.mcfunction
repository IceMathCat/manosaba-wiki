#advancement reset
advancement revoke @s only props_myc:eye_crystal

#sound
execute at @s run playsound block.beacon.activate ambient @a ~ ~ ~ 1 0.8

#particle
execute at @s as @e[distance=..16,type=!item_display,type=!block_display,type=!text_display,type=!armor_stand] at @s positioned ~ ~1 ~ run particle end_rod ~ ~ ~ 0.3 0.3 0.3 0.15 16

#effect
execute at @s run effect give @e[distance=..16,type=!item_display,type=!block_display,type=!text_display,type=!armor_stand] glowing 5 255 true