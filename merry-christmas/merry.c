#include <raylib.h>

#define size 800

float time = 0.0;
int main() { 
  InitWindow(size, size, "Merry christmas"); 
  
  Shader shader = LoadShader(0, "merry.glsl");
  int locTime = GetShaderLocation(shader, "time");

  while(!WindowShouldClose()) {
    time = GetTime();
    SetShaderValue(shader, locTime, &time, SHADER_UNIFORM_FLOAT);
    BeginDrawing();
      BeginShaderMode(shader);
        DrawRectangle(0, 0, size, size, BLACK);
      EndShaderMode();
    EndDrawing();
  }

  CloseWindow();
}
