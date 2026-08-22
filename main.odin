package main

import "core:fmt"
import "core:math/rand"
import rl "vendor:raylib"

WINDOW_HEIGHT :: 600
WINDOW_WIDTH :: 1200

particle :: struct {
	position:    rl.Vector2,
	velocity:    rl.Vector2,
	color_index: u8,
}

main :: proc() {
	rl.InitWindow(WINDOW_WIDTH, WINDOW_HEIGHT, "PARTICAL")
	rl.SetTargetFPS(60)

	particles: [50]particle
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
		rl.DrawFPS(0,0)
		for &p in particles {
			rl.DrawCircleV(p.position, 5.0, rl.Color{0, 0, 255, 255})
		}


		rl.EndDrawing()
		rl.ClearBackground(rl.Color{0, 0, 0, 255})
	}

	rl.CloseWindow()
}
