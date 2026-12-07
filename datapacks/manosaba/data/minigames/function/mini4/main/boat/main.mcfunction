# Phase 1: refresh speed and actionbar for every enabled boat.
execute as @e[type=#minigames:g4_boats,tag=g4_boat] at @s run function minigames:mini4/main/boat/update

# Phase 2: tick the out-of-control state before any new collision checks.
execute as @e[type=#minigames:g4_boats,tag=g4_boat,scores={g4OutControl=1..,g4BoatHealth=1..}] at @s run function minigames:mini4/main/boat/out_control_tick

# Phase 3: only boats that can still steer may trigger collision logic.
execute as @e[type=#minigames:g4_boats,tag=g4_boat,scores={g4OutControl=0,g4BoatHealth=1..}] at @s run function minigames:mini4/main/boat/collision_check

# Phase 4: mark current riders and maintain their autocannon item.
tag @a remove g4_boat_rider
execute as @e[type=#minigames:g4_boats,tag=g4_boat,scores={g4BoatHealth=1..}] on passengers as @s[type=player] run function minigames:mini4/main/boat/gun/rider_tick

# Phase 5: move every active bullet display and resolve hits.
execute as @e[type=minecraft:marker,tag=g4_bullet] at @s run function minigames:mini4/main/boat/gun/bullet_tick
