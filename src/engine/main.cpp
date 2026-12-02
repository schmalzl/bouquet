#include <iostream>
#include "raylib.h"
#include "../core/version.h"
#include "rlImGui.h"
#include "imgui.h"
#include "ui.h"
#include "editor/uistyle.h"

int main() {
    const int WINDOW_WIDTH = 1440;
    const int WINDOW_HEIGHT = 900;
    const int MIN_WINDOW_WIDTH = 1024;
    const int MIN_WINDOW_HEIGHT = 640;
    std::string title = std::string("bouquet ") + ENGINE_VERSION;

    SetConfigFlags(FLAG_WINDOW_RESIZABLE);
    InitWindow(WINDOW_WIDTH, WINDOW_HEIGHT, title.c_str());
    SetWindowMinSize(MIN_WINDOW_WIDTH, MIN_WINDOW_HEIGHT);
    SetTargetFPS(60);

    rlImGuiSetup(true);

    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(BLACK);
        rlImGuiBegin();

        EditorTheme::Load();
        RENDER_EDITORUI();

        rlImGuiEnd();
        EndDrawing();
    }
    rlImGuiShutdown();
    CloseWindow();
    return 0;
}