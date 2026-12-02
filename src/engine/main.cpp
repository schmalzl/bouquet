#include <iostream>
#include "raylib.h"
#include "../core/version.h"
#include "rlImGui.h"
#include "imgui.h"

int main() {
    const int WINDOW_WIDTH = 1440;
    const int WINDOW_HEIGHT = 900;
    std::string title = std::string("bouquet ") + ENGINE_VERSION;

    SetConfigFlags(FLAG_WINDOW_RESIZABLE);
    InitWindow(WINDOW_WIDTH, WINDOW_HEIGHT, title.c_str());
    SetWindowMinSize(1024, 640);
    SetTargetFPS(60);

    rlImGuiSetup(true);

    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(BLACK);

        rlImGuiBegin();
        ImGui::Begin("Test");
        ImGui::End();


        rlImGuiEnd();
        EndDrawing();
    }
    rlImGuiShutdown();
    CloseWindow();
    return 0;
}