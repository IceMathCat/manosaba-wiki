fill 439 5 476 442 9 476 air replace barrier

summon fireball 441 5.5 473 {ExplosionPower:10,Motion:[0,-2,0],Silent:true,HasVisualFire:false}
summon fireball 441 5.5 473 {ExplosionPower:10,Motion:[0,-2,0],Silent:true,HasVisualFire:false}
tp @a[tag=be_late] 441 5.2 478

schedule function tasks:frist_day_task/arrest/arrest_animition 5t
schedule function tasks:frist_day_task/blockade 5t
schedule function tasks:frist_day_task/arrest/arrest_finish 4s