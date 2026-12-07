##接受参数 $(cam)

$execute as @s at @s align x align y align z positioned ~0.5 ~0.5 ~0.5 run summon cow ~ ~ ~ {Invulnerable:true,NoAI:true,active_effects:[{id:"minecraft:invisibility",duration:-1,show_particles:false,amplifier:0}],Rotation:[90.0,0.0],Tags:["tutorial1","cam$(cam)"],Silent:true}