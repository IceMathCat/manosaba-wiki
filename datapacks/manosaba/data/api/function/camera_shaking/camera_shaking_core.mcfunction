$execute store result storage manosaba:data camera_shaking.x_yaw float 0.001 run random value -$(x_yaw)..$(x_yaw)
$execute store result storage manosaba:data camera_shaking.y_yaw float 0.001 run random value -$(y_yaw)..$(y_yaw)
execute as @s at @s run function api:camera_shaking/camera_shaking_macro with storage manosaba:data camera_shaking


return 1


##使用指南
#x_yaw为水平随机偏移，单位为1e-3度
#y_yaw为垂直随机偏移，单位为1e-3度
##调用示例：

function api:camera_shaking/camera_shaking_core {x_yaw:100,y_yaw:100}
