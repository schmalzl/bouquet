
# Bouquet Game Engine
# Build system 1.2 - GNU Make
# Copyright (c) 2026 Kian Schmalzl.

.DEFAULT_GOAL := all

# ------------------------------------------------------------
# Configuration
# ------------------------------------------------------------

PLATFORM ?= mac
PROJECT ?=

PROJECTS := engine runtime

CXXFLAGS_COMMON := -std=c++20 -O2 -Wall -Wextra -Wpedantic
LDFLAGS :=
LDLIBS :=

# ------------------------------------------------------------
# Platform configuration
# ------------------------------------------------------------

ifeq ($(PLATFORM),mac)

CXX := clang++
EXE_EXT :=
PLATFORM_LIB_DIR := mac

PLATFORM_LIBS := \
	-framework CoreVideo \
	-framework IOKit \
	-framework Cocoa \
	-framework GLUT \
	-framework OpenGL \
	-framework Metal \
	-framework QuartzCore

else ifeq ($(PLATFORM),win)

CXX := x86_64-w64-mingw32-g++
EXE_EXT := .exe
PLATFORM_LIB_DIR := win

PLATFORM_LIBS := \
	-lopengl32 \
	-lgdi32 \
	-lwinmm

else

$(error Unsupported PLATFORM '$(PLATFORM)'. Use mac or win.)

endif

# ------------------------------------------------------------
# Source discovery
# ------------------------------------------------------------

# Directories inside src/ other than engine/ and runtime/
# are considered shared source directories.

SHARED_DIRS := $(shell find src -mindepth 1 -maxdepth 1 -type d \
	! -name engine ! -name runtime | sort)

# ------------------------------------------------------------
# Include directories
# ------------------------------------------------------------

# All vendor directories.
VENDOR_INCLUDE_DIRS := $(shell find vendor -type d)

# Selected project's directories.
PROJECT_INCLUDE_DIRS := $(shell find src/$(PROJECT) -type d 2>/dev/null)

# Shared source directories.
SHARED_INCLUDE_DIRS := $(shell find $(SHARED_DIRS) -type d 2>/dev/null)

INCLUDE_FLAGS := \
	$(addprefix -I,$(VENDOR_INCLUDE_DIRS)) \
	$(addprefix -I,$(PROJECT_INCLUDE_DIRS)) \
	$(addprefix -I,$(SHARED_INCLUDE_DIRS))

# ------------------------------------------------------------
# Vendor library discovery
# ------------------------------------------------------------

# Find all supported precompiled libraries.
ALL_VENDOR_LIBS := $(shell find vendor -type f \
	\( -name '*.a' -o -name '*.dylib' -o -name '*.so' \
	   -o -name '*.dll.a' -o -name '*.lib' \))

# Select libraries for the current platform.
PLATFORM_VENDOR_LIBS := $(shell \
	find vendor -type f \
	-path '*/lib/$(PLATFORM)/*' \
	\( -name '*.a' -o -name '*.dylib' -o -name '*.so' \
	   -o -name '*.dll.a' -o -name '*.lib' \))

# Select libraries that are not in a platform-specific folder.
SHARED_VENDOR_LIBS := $(filter-out \
	$(shell find vendor -type f \
		-path '*/lib/mac/*' \
		-o -path '*/lib/win/*'), \
	$(ALL_VENDOR_LIBS))

# Combine selected platform libraries and shared libraries.
VENDOR_LIBS := $(sort \
	$(SHARED_VENDOR_LIBS) \
	$(PLATFORM_VENDOR_LIBS))


# ------------------------------------------------------------
# Project sources and objects
# ------------------------------------------------------------

# Sources belonging to the selected project and shared folders.
PROJECT_SOURCES := $(shell \
	find src/$(PROJECT) -type f -name '*.cpp' 2>/dev/null; \
	for dir in $(SHARED_DIRS); do \
		find $$dir -type f -name '*.cpp' 2>/dev/null; \
	done | sort)

# Dear ImGui and rlImGui are engine-only dependencies.
ifeq ($(PROJECT),engine)

IMGUI_DIR := vendor/rlImGui/imgui

PROJECT_VENDOR_SOURCES := \
	vendor/rlImGui/rlImGui.cpp \
	$(IMGUI_DIR)/imgui.cpp \
	$(IMGUI_DIR)/imgui_draw.cpp \
	$(IMGUI_DIR)/imgui_tables.cpp \
	$(IMGUI_DIR)/imgui_widgets.cpp

else

PROJECT_VENDOR_SOURCES :=

endif

# Combine project and vendor source files.
ALL_PROJECT_SOURCES := \
	$(PROJECT_SOURCES) \
	$(PROJECT_VENDOR_SOURCES)

# Preserve source directory structure inside the object directory.
PROJECT_OBJECTS := $(patsubst %.cpp,bin/$(PLATFORM)/obj/$(PROJECT)/%.o,$(ALL_PROJECT_SOURCES))

PROJECT_EXECUTABLE := bin/$(PLATFORM)/$(PROJECT)$(EXE_EXT)


# ------------------------------------------------------------
# Build rules
# ------------------------------------------------------------

.PHONY: all mac win build engine runtime \
	engine-mac engine-win runtime-mac runtime-win \
	clean clean-mac clean-win help _build-project

# Build both platforms.
all: mac win

# Build all projects for macOS.
mac:
	@$(MAKE) --no-print-directory PLATFORM=mac build

# Build all projects for Windows.
win:
	@$(MAKE) --no-print-directory PLATFORM=win build

# Build every project containing C++ source files.
build:
	@set -e; \
	for project in $(PROJECTS); do \
		if find src/$$project -type f -name '*.cpp' -print -quit 2>/dev/null | grep -q .; then \
			echo ""; \
			echo "Building $$project for $(PLATFORM)..."; \
			$(MAKE) --no-print-directory PLATFORM=$(PLATFORM) PROJECT=$$project _build-project; \
		else \
			echo ""; \
			echo "Skipping $$project: no .cpp source files found."; \
		fi; \
	done

# Individual project targets.
engine:
	@$(MAKE) --no-print-directory PLATFORM=$(PLATFORM) PROJECT=engine _build-project

runtime:
	@$(MAKE) --no-print-directory PLATFORM=$(PLATFORM) PROJECT=runtime _build-project

# Explicit platform/project shortcuts.
engine-mac:
	@$(MAKE) --no-print-directory PLATFORM=mac PROJECT=engine _build-project

engine-win:
	@$(MAKE) --no-print-directory PLATFORM=win PROJECT=engine _build-project

runtime-mac:
	@$(MAKE) --no-print-directory PLATFORM=mac PROJECT=runtime _build-project

runtime-win:
	@$(MAKE) --no-print-directory PLATFORM=win PROJECT=runtime _build-project

# ------------------------------------------------------------
# Individual project compilation
# ------------------------------------------------------------

ifeq ($(strip $(PROJECT)),)

_build-project:
	@echo "Error: specify PROJECT=engine or PROJECT=runtime."
	@exit 1

else ifeq ($(strip $(ALL_PROJECT_SOURCES)),)

_build-project:
	@echo "Error: no C++ source files found for $(PROJECT)."
	@exit 1

else

_build-project: $(PROJECT_EXECUTABLE)
	@echo ""
	@echo "Successfully built: $(PROJECT_EXECUTABLE)"

# Link executable.
$(PROJECT_EXECUTABLE): $(PROJECT_OBJECTS) $(VENDOR_LIBS)
	@mkdir -p $(dir $@)
	$(CXX) $(LDFLAGS) -o $@ \
		$(PROJECT_OBJECTS) \
		$(VENDOR_LIBS) \
		$(PLATFORM_LIBS) \
		$(LDLIBS)


# Compile project, shared and selected vendor source files.
bin/$(PLATFORM)/obj/$(PROJECT)/%.o: %.cpp
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS_COMMON) $(CXXFLAGS) \
		$(INCLUDE_FLAGS) \
		-MMD -MP \
		-c $< -o $@


# Automatically include generated dependency files.
-include $(PROJECT_OBJECTS:.o=.d)

endif

# ------------------------------------------------------------
# Cleaning
# ------------------------------------------------------------

clean: clean-mac clean-win

clean-mac:
	rm -rf bin/mac

clean-win:
	rm -rf bin/win

# ------------------------------------------------------------
# Help
# ------------------------------------------------------------

help:
	@echo ""
	@echo "Bouquet Build System"
	@echo "--------------------------------------------"
	@echo "make                 Build all projects for Mac and Windows"
	@echo "make mac             Build all projects for Mac"
	@echo "make win             Build all projects for Windows"
	@echo "make engine          Build engine for selected platform"
	@echo "make runtime         Build runtime for selected platform"
	@echo "make engine-mac      Build engine for Mac"
	@echo "make engine-win      Build engine for Windows"
	@echo "make runtime-mac     Build runtime for Mac"
	@echo "make runtime-win     Build runtime for Windows"
	@echo "make clean           Remove all generated build files"
	@echo "make clean-mac       Remove Mac build files"
	@echo "make clean-win       Remove Windows build files"
	@echo "make help            Show this help"
	@echo ""
