
tag @s add parry
execute if items entity @s weapon.mainhand white_stained_glass[item_model="manosaba:parry"] run schedule function props_rain:regive/common/parry_mainhand 2t replace
execute if items entity @s weapon.offhand white_stained_glass[item_model="manosaba:parry"] run schedule function props_rain:regive/common/parry_offhand 2t replace
advancement revoke @s only props_rain:parry

scoreboard players add @s parry_time 20
playsound entity.experience_orb.pickup master @a[tag=parry]

effect give @s resistance 1 4 true
