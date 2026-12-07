
data modify storage api:oob UUID set from entity @s profile.id
execute at @s as @a[scores={ready=1,dead=0},distance=..10] if predicate api:is_moving_onground unless predicate manosaba:is_sneaking run function api:oob/sound/playsound/step with storage api:oob
