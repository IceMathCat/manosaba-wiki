scoreboard players set @a frozen_time 0
scoreboard players set @a burning_time 0
schedule clear props_mtiao:effection/thrown_object/ice/circle
schedule clear props_mtiao:effection/thrown_object/fire/circle
tag @e[tag=temp_freeze_target] remove temp_freeze_target
tag @e[tag=frozen_carrier_target] remove frozen_carrier_target
tag @e[tag=temp_burning_target] remove temp_burning_target
tag @e[tag=burning_carrier_target] remove burning_carrier_target
advancement revoke @a only props_mtiao:bottled_ice
advancement revoke @a only props_mtiao:bottled_fire
advancement revoke @a only props_mtiao:fear_target
tag @a[tag=fearing] remove fearing
tag @e[tag=fear_shooter] remove fear_shooter
tag @a[tag=vampire] remove vampire
scoreboard players set @a bow 0
scoreboard players set @a ArrowCount 0
advancement revoke @a only props_mtiao:eject_button