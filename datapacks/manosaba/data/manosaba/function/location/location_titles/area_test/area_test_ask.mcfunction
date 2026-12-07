##自调用组件，游戏开始时启动
##delay:20ticks

execute as @a[scores={ready=1,dead=0}] run function manosaba:location/location_titles/area_test/area_test_main

#自调用
schedule function manosaba:location/location_titles/area_test/area_test_ask 20t