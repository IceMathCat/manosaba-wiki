#k=sqrt(x^2+y^2+z^2)
#n=k/(1-0.0833d)
$data merge storage api_explosion_parameter {x:$(x),y:$(y),z:$(z)}

execute store result storage api_explosion_parameter x*10^2 int 1 run data get storage api_explosion_parameter x 100
execute store result storage api_explosion_parameter y*10^2 int 1 run data get storage api_explosion_parameter y 100
execute store result storage api_explosion_parameter z*10^2 int 1 run data get storage api_explosion_parameter z 100

execute store result score x*10^2 apiExplosionParameter run data get storage api_explosion_parameter x*10^2
execute store result score y*10^2 apiExplosionParameter run data get storage api_explosion_parameter y*10^2
execute store result score z*10^2 apiExplosionParameter run data get storage api_explosion_parameter z*10^2

scoreboard players operation x*10^2 apiExplosionParameter *= x*10^2 apiExplosionParameter
scoreboard players operation y*10^2 apiExplosionParameter *= y*10^2 apiExplosionParameter
scoreboard players operation z*10^2 apiExplosionParameter *= z*10^2 apiExplosionParameter

scoreboard players set (x^2+y^2+z^2)*10^4 apiExplosionParameter 0
scoreboard players operation (x^2+y^2+z^2)*10^4 apiExplosionParameter += x*10^2 apiExplosionParameter
scoreboard players operation (x^2+y^2+z^2)*10^4 apiExplosionParameter += y*10^2 apiExplosionParameter
scoreboard players operation (x^2+y^2+z^2)*10^4 apiExplosionParameter += z*10^2 apiExplosionParameter


#Newton sqrt
#init
scoreboard players set sqrt(x^2+y^2+z^2)*10^2_last_iter apiExplosionParameter 0
scoreboard players set sqrt(x^2+y^2+z^2)*10^2_this_iter apiExplosionParameter 0
scoreboard players set sqrt(x^2+y^2+z^2)*10^2_initial_iter apiExplosionParameter 0
scoreboard players set sqrt(x^2+y^2+z^2)*10^2 apiExplosionParameter 0
scoreboard players operation sqrt(x^2+y^2+z^2)*10^2_initial_iter apiExplosionParameter = (x^2+y^2+z^2)*10^4 apiExplosionParameter
scoreboard players operation sqrt(x^2+y^2+z^2)*10^2_last_iter apiExplosionParameter = sqrt(x^2+y^2+z^2)*10^2 apiExplosionParameter
scoreboard players operation sqrt(x^2+y^2+z^2)*10^2_last_iter apiExplosionParameter /= $2 apiExplosionParameter

#iteration
function api:explosion_motion/newton_sqrt_iteration
function api:explosion_motion/newton_sqrt_iteration
function api:explosion_motion/newton_sqrt_iteration
function api:explosion_motion/newton_sqrt_iteration
function api:explosion_motion/newton_sqrt_iteration
function api:explosion_motion/newton_sqrt_iteration
function api:explosion_motion/newton_sqrt_iteration
function api:explosion_motion/newton_sqrt_iteration
function api:explosion_motion/newton_sqrt_iteration
function api:explosion_motion/newton_sqrt_iteration
function api:explosion_motion/newton_sqrt_iteration
function api:explosion_motion/newton_sqrt_iteration
function api:explosion_motion/newton_sqrt_iteration
function api:explosion_motion/newton_sqrt_iteration
function api:explosion_motion/newton_sqrt_iteration

scoreboard players operation sqrt(x^2+y^2+z^2)*10^2 apiExplosionParameter = sqrt(x^2+y^2+z^2)*10^2_this_iter apiExplosionParameter

#unit vector
$data merge storage api_explosion_parameter {x:$(x),y:$(y),z:$(z)}

execute store result storage api_explosion_parameter x*10^4 int 1 run data get storage api_explosion_parameter x 10000
execute store result storage api_explosion_parameter y*10^4 int 1 run data get storage api_explosion_parameter y 10000
execute store result storage api_explosion_parameter z*10^4 int 1 run data get storage api_explosion_parameter z 10000

execute store result score x*10^4 apiExplosionParameter run data get storage api_explosion_parameter x*10^4
execute store result score y*10^4 apiExplosionParameter run data get storage api_explosion_parameter y*10^4
execute store result score z*10^4 apiExplosionParameter run data get storage api_explosion_parameter z*10^4

execute store result storage api_explosion_parameter unit_vector_x float -0.0345 run scoreboard players operation x*10^4 apiExplosionParameter /= sqrt(x^2+y^2+z^2)*10^2 apiExplosionParameter
execute store result storage api_explosion_parameter unit_vector_y float -0.0345 run scoreboard players operation y*10^4 apiExplosionParameter /= sqrt(x^2+y^2+z^2)*10^2 apiExplosionParameter
execute store result storage api_explosion_parameter unit_vector_z float -0.0345 run scoreboard players operation z*10^4 apiExplosionParameter /= sqrt(x^2+y^2+z^2)*10^2 apiExplosionParameter
#number of crystal
execute store result storage api_explosion_parameter crystal_number int 1 run scoreboard players operation sqrt(x^2+y^2+z^2)*10^2 apiExplosionParameter /= $8 apiExplosionParameter





