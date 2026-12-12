package main

import "core:fmt"
import "core:math"
import rl "vendor:raylib"


main :: proc() {


	fmt.println("Project AGI -- v0.1 -- Maxim Kozlov")

	rl.SetConfigFlags(rl.ConfigFlags{.WINDOW_RESIZABLE})

	rl.InitWindow(GAME_WIDTH, GAME_HEIGHT, "Project AGI")
	defer rl.CloseWindow()

    rl.MaximizeWindow()

	game_tex := rl.LoadRenderTexture(GAME_WIDTH, GAME_HEIGHT)
	defer rl.UnloadRenderTexture(game_tex)

	for !rl.WindowShouldClose() {

		screen_size := rl.Vector2{f32(rl.GetScreenWidth()), f32(rl.GetScreenHeight())}

		scale := math.min(screen_size.x / GAME_RES.x, screen_size.y / GAME_RES.y)

		rl.BeginTextureMode(game_tex)
		rl.ClearBackground(rl.RED)
		rl.EndTextureMode()

		rl.BeginDrawing()
		rl.ClearBackground(rl.BLACK)

		rl.DrawTexturePro(
			game_tex.texture,
			rl.Rectangle{0.0, 0.0, GAME_RES.x, -GAME_RES.y},
			rl.Rectangle {
				screen_size.x / 2.0 - (GAME_RES.x * scale) / 2.0,
				screen_size.y / 2.0 - (GAME_RES.y * scale) / 2.0,
				GAME_RES.x * scale,
				GAME_RES.y * scale,
			},
			{0.0, 0.0},
			0.0,
			rl.WHITE,
		)

		rl.EndDrawing()
	}


}
