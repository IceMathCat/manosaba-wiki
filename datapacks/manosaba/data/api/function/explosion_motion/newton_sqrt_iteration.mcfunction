scoreboard players operation sqrt(x^2+y^2+z^2)*10^2_this_iter apiExplosionParameter = sqrt(x^2+y^2+z^2)*10^2_initial_iter apiExplosionParameter
scoreboard players operation sqrt(x^2+y^2+z^2)*10^2_this_iter apiExplosionParameter /= sqrt(x^2+y^2+z^2)*10^2_last_iter apiExplosionParameter
scoreboard players operation sqrt(x^2+y^2+z^2)*10^2_this_iter apiExplosionParameter += sqrt(x^2+y^2+z^2)*10^2_last_iter apiExplosionParameter
scoreboard players operation sqrt(x^2+y^2+z^2)*10^2_this_iter apiExplosionParameter /= $2 apiExplosionParameter
scoreboard players operation sqrt(x^2+y^2+z^2)*10^2_last_iter apiExplosionParameter = sqrt(x^2+y^2+z^2)*10^2_this_iter apiExplosionParameter
