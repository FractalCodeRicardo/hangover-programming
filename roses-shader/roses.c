#include <raylib.h>
#define size 500

float time = 0.0;

int main() {

  InitWindow(size, size, "Roses");

  Shader shader = LoadShader(0, "roses.glsl");

  int timeLoc = GetShaderLocation(shader, "time");
  while (!WindowShouldClose()) {

    time = GetTime();
    SetShaderValue(shader, timeLoc, &time, SHADER_UNIFORM_FLOAT);

    BeginDrawing();
      BeginShaderMode(shader);
        DrawRectangle(0, 0, size, size, BLACK);
      EndShaderMode();
    EndDrawing();
  }

  CloseWindow();
}
