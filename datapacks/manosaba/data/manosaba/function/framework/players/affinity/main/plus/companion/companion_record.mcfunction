#temp tag (+)
tag @s add companion_recording

# #debug
# say companion_Record

execute at @s as @a[scores={ready=1,dead=0},tag=!companion_recording,distance=..6] run function manosaba:framework/players/affinity/main/plus/companion/record_num

#temp tag (-)
tag @s remove companion_recording