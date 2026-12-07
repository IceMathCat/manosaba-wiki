advancement revoke @s only props_mtiao:tablet

execute if items entity @s weapon.mainhand glow_ink_sac run schedule function props_mtiao:regive/common/tablet_mainhand 2t
execute if items entity @s weapon.offhand glow_ink_sac run schedule function props_mtiao:regive/common/tablet_offhand 2t

playsound entity.ghast.scream player @s
scoreboard players set @s scatter 1000
effect give @s darkness 3 0 true
effect give @s slowness 3 0 true
execute as @a if score @s TalentSort matches 23 run attribute @s attack_damage modifier add scatter 0.15 add_multiplied_total
execute as @a if score @s TalentSort matches 23 run attribute @s movement_speed base set 0.18