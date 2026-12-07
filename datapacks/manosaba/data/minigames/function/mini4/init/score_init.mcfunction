# Recreate every objective used by mini4 boat logic.
scoreboard objectives remove g4BoatSpeed
scoreboard objectives remove g4BoatHealth
scoreboard objectives remove g4BoatInit
scoreboard objectives remove g4OutControl
scoreboard objectives remove g4GunGiven
scoreboard objectives remove g4PlayerId
scoreboard objectives remove g4PrevX
scoreboard objectives remove g4PrevY
scoreboard objectives remove g4PrevZ
scoreboard objectives remove g4PosX
scoreboard objectives remove g4PosY
scoreboard objectives remove g4PosZ
scoreboard objectives remove g4Dx
scoreboard objectives remove g4Dy
scoreboard objectives remove g4Dz
scoreboard objectives remove g4HitDamage
scoreboard objectives remove g4SpeedRaw
scoreboard objectives remove g4SpeedPrev1
scoreboard objectives remove g4SpeedPrev2
scoreboard objectives remove g4BulletAge
scoreboard objectives remove g4BulletOwner
scoreboard objectives remove g4AbsX
scoreboard objectives remove g4AbsY
scoreboard objectives remove g4AbsZ
scoreboard objectives remove g4Dist2
scoreboard objectives remove g4Sqrt
scoreboard objectives remove g4Tmp
scoreboard objectives remove g4Tmp2
scoreboard objectives remove g4Scale
scoreboard objectives remove g4Const
scoreboard objectives remove g4DispInt
scoreboard objectives remove g4DispFrac
scoreboard objectives remove g4SpinYaw
scoreboard objectives remove g4Overheat

# Boat state.
scoreboard objectives add g4BoatSpeed dummy
scoreboard objectives add g4BoatHealth dummy
scoreboard objectives add g4BoatInit dummy
scoreboard objectives add g4OutControl dummy
scoreboard objectives add g4GunGiven dummy
scoreboard objectives add g4PlayerId dummy
scoreboard objectives add g4SpinYaw dummy

# Per-tick sampled position and velocity components, scaled by 1000.
scoreboard objectives add g4PrevX dummy
scoreboard objectives add g4PrevY dummy
scoreboard objectives add g4PrevZ dummy
scoreboard objectives add g4PosX dummy
scoreboard objectives add g4PosY dummy
scoreboard objectives add g4PosZ dummy
scoreboard objectives add g4Dx dummy
scoreboard objectives add g4Dy dummy
scoreboard objectives add g4Dz dummy
scoreboard objectives add g4HitDamage dummy
scoreboard objectives add g4SpeedRaw dummy
scoreboard objectives add g4SpeedPrev1 dummy
scoreboard objectives add g4SpeedPrev2 dummy
scoreboard objectives add g4BulletAge dummy
scoreboard objectives add g4BulletOwner dummy
scoreboard objectives add g4AbsX dummy
scoreboard objectives add g4AbsY dummy
scoreboard objectives add g4AbsZ dummy
scoreboard objectives add g4Dist2 dummy
scoreboard objectives add g4Sqrt dummy
scoreboard objectives add g4Tmp dummy
scoreboard objectives add g4Tmp2 dummy
scoreboard objectives add g4Scale dummy
scoreboard objectives add g4Const dummy
scoreboard objectives add g4DispInt dummy
scoreboard objectives add g4DispFrac dummy

# Constants shared by conversion and Newton iteration.
scoreboard players set $1000 g4Scale 1000
scoreboard players set $36 g4Const 36
scoreboard players set $5 g4Const 5
scoreboard players set $100 g4Const 100
scoreboard players set $101 g4Const 101
scoreboard players set $200 g4Const 200
scoreboard players set $4 g4Const 4
scoreboard players set $3 g4Const 3
scoreboard players set $2 g4Const 2
scoreboard players set $0 g4Const 0
scoreboard players set $-1 g4Const -1
scoreboard players set $player_next g4PlayerId 1


#道具变量
scoreboard objectives add g4BananaPeelCD dummy
scoreboard objectives add g4Overheat dummy

#随机地图
scoreboard objectives add g4RandomMap dummy