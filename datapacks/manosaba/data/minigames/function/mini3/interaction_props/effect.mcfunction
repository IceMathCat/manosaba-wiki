#无法跳跃（震撼）霉运ID31
execute if entity @s[nbt={active_effects:[{id:"minecraft:unluck",amplifier:31b}]}] run attribute @s minecraft:jump_strength base set 0
execute unless entity @s[nbt={active_effects:[{id:"minecraft:unluck",amplifier:31b}]}] run attribute @s minecraft:jump_strength base set 0.42
#缩小 幸运ID31
execute if entity @s[nbt={active_effects:[{id:"minecraft:luck",amplifier:31b}]}] run attribute @s minecraft:scale modifier add 3-1-1-1-1 -0.75 add_multiplied_total
execute if entity @s[nbt={active_effects:[{id:"minecraft:luck",amplifier:31b}]}] run attribute @s minecraft:max_health modifier add 3-1-1-1-1 -4 add_value
execute unless entity @s[nbt={active_effects:[{id:"minecraft:luck",amplifier:31b}]}] run attribute @s minecraft:scale modifier remove 3-1-1-1-1
execute unless entity @s[nbt={active_effects:[{id:"minecraft:luck",amplifier:31b}]}] run attribute @s minecraft:max_health modifier remove 3-1-1-1-1
#无法移动 不祥之兆ID31
execute if entity @s[nbt={active_effects:[{id:"minecraft:bad_omen",amplifier:31b}]}] at @s run tp @s @s