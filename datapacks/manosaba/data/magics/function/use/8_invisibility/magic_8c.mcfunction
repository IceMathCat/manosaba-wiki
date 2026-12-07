advancement revoke @s only magics:8_invisibility/magic8c
execute unless score @s MagicSort matches 8 run return fail
schedule clear magics:effection/8_invisibility/magic8b_end

tp @n[tag=8b_npc]
function magics:effection/8_invisibility/magic8b_end
