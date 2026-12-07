# Big feedback when a boat runs out of health.
particle minecraft:explosion_emitter ~ ~0.5 ~ 0 0 0 0 1 force
playsound minecraft:entity.generic.explode master @a ~ ~ ~ 16 1


execute on passengers at @s run function minigames:mini4/main/eliminate


# Remove the boat entity after the effect.
kill @s
