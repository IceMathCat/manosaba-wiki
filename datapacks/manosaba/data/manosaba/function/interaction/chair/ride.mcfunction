$execute at @s run ride @s mount @n[distance=..10,type=interaction,nbt={interaction:{player:$(UUID)}},tag=chair]
$data modify entity @n[distance=..10,type=interaction,nbt={interaction:{player:$(UUID)}},tag=chair] interaction set value {}

