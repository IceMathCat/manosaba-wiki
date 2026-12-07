execute as @e[type=armor_stand,tag=chair,nbt={OnGround:true}] at @s run summon interaction ~ ~ ~ {height:0.1,width:1.1,Tags:["chair"]}
kill @e[type=armor_stand,tag=chair,nbt={OnGround:true}]
execute if entity @e[type=armor_stand,tag=chair] run schedule function manosaba:interaction/chair/chair_place 2t