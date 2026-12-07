
tag @s add oob

data modify storage api:oob scale set from entity @s attributes[{id:"minecraft:scale"}].base
data modify storage api:oob UUID set from entity @s UUID
data modify storage api:oob Rotation set from entity @s Rotation
data modify storage api:oob active_effects set from entity @s active_effects

function api:oob/enter/mark with storage api:oob

schedule function api:oob/detect 4t

