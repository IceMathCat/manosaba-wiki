
##视线检测
tag @s add eye_detect
summon armor_stand ~ ~ ~ {\
    attributes:[{id:scale,base:0.1f}],\
    Tags:["eye_detect"],\
    Marker:true,\
    Silent: true\
}
execute rotated as @s positioned ^ ^ ^4 run tp @n[type=armor_stand,tag=eye_detect] ~ ~ ~ facing entity @s

#射线校验
function manosaba:framework/survey/magnify_ray/ray_cast_test

#校验
execute store result storage manosaba:survey taskNum int 1.0 run scoreboard players get @s taskNum
execute store result storage manosaba:survey num int 1.0 run scoreboard players get @s num
execute at @n[type=armor_stand,tag=eye_detect] as @n[type=armor_stand,scores={surveyenable=1},distance=..0.6] run function manosaba:framework/survey/magnify_ray/check with storage manosaba:survey
#execute at @n[type=armor_stand,tag=eye_detect] run say @n[tag=surveyP,distance=..0.6]

#tail
kill @n[type=armor_stand,tag=eye_detect]
tag @s remove eye_detect