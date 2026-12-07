effect give @a[scores={ready=1,dead=0}] blindness 7 255 true
effect give @a[scores={ready=1,dead=0}] darkness 7 255 true
$execute at @s run tp @a[scores={num=$(CustomName),ready=1,dead=0}] ~ ~3 ~ facing -113.5 32.5 469.5

###单次调用组件