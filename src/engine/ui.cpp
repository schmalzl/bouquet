#include <iostream>
#include "raylib.h"
#include "../core/version.h"
#include "rlImGui.h"
#include "imgui.h"
#include "ui.h"

void RENDER_EDITORUI() {
    if (ImGui::BeginMainMenuBar()) {
        if (ImGui::BeginMenu("File")) {
            ImGui::EndMenu();
        }
        if (ImGui::BeginMenu("Project")) {
            ImGui::EndMenu();
        }
        if (ImGui::BeginMenu("View")) {
            ImGui::EndMenu();
        }
        if (ImGui::BeginMenu("Build")) {
            ImGui::EndMenu();
        }
        if (ImGui::BeginMenu("Editor")) {
            ImGui::EndMenu();
        }
        if (ImGui::BeginMenu("Help")) {
            ImGui::EndMenu();
        }

        ImGui::EndMainMenuBar();
    }

    ImGui::Begin("Files");
    ImGui::End();
}