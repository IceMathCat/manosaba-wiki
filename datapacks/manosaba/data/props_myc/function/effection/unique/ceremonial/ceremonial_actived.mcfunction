#score set
scoreboard players set @a[tag=cere_sword_give] cereT 11

#item
execute as @a[tag=cere_sword_give] run function props_myc:regive/unique/ceremonial/ceremonial_actived_regive

#xpset
xp set @a[tag=cere_sword_give] 10 levels

#attribute reset
execute as @a[tag=cere_sword_give] run attribute @s attack_speed base set 4

#tag(-)
tag @a[tag=cere_sword_give] remove cere_sword_give

#func minus
function props_myc:effection/unique/ceremonial/ceremonial_minus
