kill @s
playsound minecraft:entity.dragon_fireball.explode master @a
effect give @a[scores={ready=1,dead=0},distance=..1.5] minecraft:blindness 10 0 true
effect give @a[scores={ready=1,dead=0},distance=..1.5] minecraft:slowness 15 4 true
effect give @a[scores={ready=1,dead=0},distance=..1.5] minecraft:weakness 20 4 true
execute as @a[scores={ready=1,dead=0},distance=..1.5] run damage @s 6
