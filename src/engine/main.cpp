#include <iostream>
#include "raylib.h"

int main() {
    std::cout << "Hello, World (engine)!" << std::endl;

    InitWindow(600, 400, "Engine");

    while (!WindowShouldClose()) {
        BeginDrawing();
        EndDrawing();
    }
    CloseWindow();
    return 0;
}