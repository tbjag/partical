package main

import "core:fmt"
import "core:math"
import "core:math/rand"
import rl "vendor:raylib"

WINDOW_HEIGHT :: 600
WINDOW_WIDTH :: 1200
PARTICLE_NUM :: 1000

particle :: struct {
	position:    rl.Vector2,
	velocity:    rl.Vector2,
	color_index: u8,
}

main :: proc() {
	rl.InitWindow(WINDOW_WIDTH, WINDOW_HEIGHT, "PARTICAL")
	rl.SetTargetFPS(60)

	particles: [PARTICLE_NUM]particle
	// assign starting positions
	for &particle in particles {
		particle.position = {
			rand.float32_range(0, WINDOW_WIDTH),
			rand.float32_range(0, WINDOW_HEIGHT),
		}
	}


	for {
		if rl.WindowShouldClose() || rl.IsKeyPressed(rl.KeyboardKey.ESCAPE) {
			break
		}
		time := rl.GetTime()

		rl.BeginDrawing()
		rl.ClearBackground(rl.Color{0, 0, 0, 255})
		rl.DrawFPS(0, 0)
		for &particle in particles {
			rl.DrawCircleV(particle.position, 5.0, rl.Color{0, 0, 255, 255})
		}

		for i := 0; i < PARTICLE_NUM; i += 1 {
			for j := 0; j < PARTICLE_NUM; j += 1 {
				if i == j do continue

				x_diff := math.abs(particles[i].position[0] - particles[j].position[0])
				y_diff := math.abs(particles[i].position[1] - particles[j].position[1])
				distance := math.pow(x_diff, 2) + math.pow(y_diff, 2)
				// fmt.printfln("(i,j) : %f", distance)
			}
		}
		rl.EndDrawing()
	}

	rl.CloseWindow()
}
