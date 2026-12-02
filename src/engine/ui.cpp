#include <iostream>
#include "raylib.h"
#include "../core/version.h"
#include "rlImGui.h"
#include "imgui.h"
#include "ui.h"

void RENDER_EDITORUI() {
    if (ImGui::BeginMainMenuBar()) {
        if (ImGui::BeginMenu("File")) {
            ImGui::MenuItem("New Project");
            ImGui::MenuItem("Open Project");
            ImGui::Separator();
            ImGui::MenuItem("Write save");
            ImGui::Separator();
            ImGui::MenuItem("Editor Preferences");
            ImGui::MenuItem("Quit");
            ImGui::EndMenu();
        }
        if (ImGui::BeginMenu("Project")) {
            ImGui::MenuItem("Project Settings");
            if(ImGui::BeginMenu("Version Control")) {
                ImGui::MenuItem("Initialize Git Repository");
                ImGui::MenuItem("Branch Repository");
                ImGui::Separator();
                ImGui::MenuItem("Update staged changes.");
                ImGui::Separator();
                ImGui::MenuItem("Commit Changes");
                ImGui::MenuItem("Push Changes");
                ImGui::Separator();
                ImGui::MenuItem("About bouquet versioning");
                ImGui::EndMenu();
            }
            ImGui::EndMenu();
        }
        if (ImGui::BeginMenu("View")) {
            ImGui::MenuItem("Minimize");
            ImGui::MenuItem("Fullscreen");
            ImGui::EndMenu();
        }
        if (ImGui::BeginMenu("Build")) {
            if(ImGui::BeginMenu("Build Debug")) {
                ImGui::MenuItem("Windows");
                ImGui::MenuItem("MacOS");
                ImGui::EndMenu();
            }
            if(ImGui::BeginMenu("Build Release")) {
                ImGui::MenuItem("Windows");
                ImGui::MenuItem("MacOS");
                ImGui::EndMenu();
            }
            ImGui::EndMenu();
        }
        if (ImGui::BeginMenu("Editor")) {
            ImGui::EndMenu();
        }
        if (ImGui::BeginMenu("Help")) {
            ImGui::MenuItem("About bouquet");
            ImGui::Separator();
            ImGui::MenuItem("View GitHub Repository");
            ImGui::MenuItem("Documentation");
            ImGui::MenuItem("Report Issue & Bug");
            ImGui::Separator();
            ImGui::MenuItem("View License");
            ImGui::EndMenu();
        }

        ImGui::EndMainMenuBar();
    }

    ImGui::Begin("Files");
    ImGui::End();
}