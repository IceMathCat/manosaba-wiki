# Spin at a fixed speed while out of control.
tp @s ~ ~ ~ ~24 ~

# Warn riders that steering and collision checks are disabled.
execute on passengers as @s[type=player] run function minigames:mini4/main/boat/show_out_control

# Count down the lockout timer.
scoreboard players remove @s g4OutControl 1
