tag @s add kill_from
$execute as @a[scores={ready=1,dead=0,num=$(num)}] unless items entity @s container.* oxidized_copper_door run damage @s 999 generic_kill by @p[tag=kill_from]
tag @a remove kill_from