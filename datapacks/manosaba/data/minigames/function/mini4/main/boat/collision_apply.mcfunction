# Switch to the victim while the attacker still carries g4_self.
# The victim will copy all hit data from that marked attacker into its own scores.
execute as @e[tag=g4_target,limit=1,sort=nearest,distance=..2.5] at @s run function minigames:mini4/main/boat/collision_receive
