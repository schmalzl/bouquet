<h1 align="center">bouquet</h1>

<div align="center">

<center><b><i>"The reasonable man adapts himself to the world: the unreasonable one persists in trying to adapt the world to himself. Therefore all progress depends on the unreasonable man."</i></b></center> <a href="https://de.wikipedia.org/wiki/George_Bernard_Shaw">-George Bernard Shaw</a>

<br>

![Built with](https://img.shields.io/badge/Built%20with-C%2B%2B20-informational?style=flat-square&logo=cplusplus)
![macOS · Windows](https://img.shields.io/badge/macOS%20%C2%B7%20Windows%20%C2%B7%20-support-blue?style=flat-square)
![License](https://img.shields.io/badge/License-MIT-inactive?style=flat-square)
![status](https://img.shields.io/badge/status-early%20alpha-yellow?style=flat-square)
<br>
![Version](https://img.shields.io/badge/Version-0.1.0-informational?style=flat-square)
![built without](https://img.shields.io/badge/built%20without-AI-lightgrey?style=flat-square)

| [The Pitch](#the-pitch) - [Features](#features) - [Getting Started](#getting-started) - [How it works](#how-it-works) - [Demo](#demo) - [The Goal](#the-goal) |
:----------------------------------------------------------: |
| [Releases & Changelogs](#releases--changelogs) - [Documentation](#documentation) -[Statistics](#statistics) - [Support & FAQ](#support--faq) - [Gallery](#gallery) - [Credits](#credits) - [License](#license)

</div>

<table style="border: none; border-collapse: collapse;">
<tr>
<td width="45%" align="center" valign="middle" style="border: none;">
<img src="./docs/assets/logo_static1.png" width="100%" alt="Bouquet Engine">
</td>
<td width="55%" valign="middle" style="border: none;">


**An open-source game engine written in C++, designed to provide a lightweight, modular and cross-platform foundation for game development focusing on point & click navigation, complex simulation and storytelling.**


Bouquet is designed to provide a comprehensive set of built-in systems, including navigation, inventory management and background processing. These implementations are integrated directly into the engine, allowing developers to focus on game-specific functionality rather than repeatedly developing foundational systems from scratch.

</td>
</tr>
</table>

<div align="center">


### The Pitch
bouquet is a light-weight game making engine/tool designed for simplifying long and complex story-driven or data-heavy games like point&click adventures. It is capable of taking away most of the boiler-plate code for buttons, image loading and data management. the bouquet engine outputs a data file containing links for the bouquet runtime, which is static and comes pre-compiled.

It favors simplicity and productivity toward this goal and lacks certain features commonly found in more high-level engines and game makers. It is particularly suited to build for windows and macOS operating systems, Linux support is a passive WIP.

### Features

</div>

### Getting Started

### How it works

### The Goal
Right now (and probably for quite a long time in the future as well), bouquet will be more of a game maker rather than a fully fletched engine with maximised flexibility when it comes to creating games.
<br>I am still a student in german high school with my A-Level exams coming up soon, so I wont be able to develop this project as actively as I would have wanted. bouquet will remain a free and open-source software for as long as I can support it.

Also see [todo.txt](./docs/todo.txt) for more information about upcoming features already added to the feature queue.

### Releases & Changelogs
Reading the changelogs is a good way to keep up to date with the things bouquet has to offer, and maybe will give you ideas of some features that you've been ignoring until now!
<br> See: [changelogs.txt](./docs/changelogs.txt).

### Documentation
A fully fletched and decorated documentation about the bouquet editor and runtime are available [here](./docs/docs.md).
<br><sub>I will try to always keep the docs updated to the current version. Looking at the [Changelogs](./docs/changelogs.txt) is also always a good a idea to keep yourself updated.</sub>

### Statistics
For detailed and decorated runtime and engine statistics, view [statistics.txt](./docs/statistics.txt)

### Support & FAQ
New here? For first-time users and users having trouble installing and working with bouquet,
<br>See: [Getting Started](#getting-started) and [docs.md](./docs/docs.md) for many tutorials and references.
<br>See: Changes in [changelogs.txt](./docs/changelogs.txt).
<br>See: [Issues](https://github.com/schmalzl/bouquet/issues) for open and closed issues other community members are having.

### Gallery
*coming soon*

### Credits
Developed and published by Kian Schmalzl on GitHub.

"I hated creating complex games in AAA game engines, no matter if it had a complex story, dialogues or a point and click mechanic. Scripts everywhere made it a mess quickly. To solve this problem, I created an engine that handles the boilerplate mechanisms in the background so developers can focus on actually creating games fast."

Embeds [raylib](https://github.com/raysan5/raylib) rendering library by Ramon Santamaria (zlib license).
<br>Embeds [rlImGui](https://github.com/raylib-extras/rlImGui/tree/main) backend for raylib by Jeffery Myers (zlib license).
<br>Embeds [dear imgui](https://github.com/ocornut/imgui) ui library by Omar Cornut (MIT license).
<br>Embeds [rini](https://github.com/raysan5/rini) file reader by Ramon Santamaria (zlib license).
<br>Uses [Roboto Mono](https://fonts.google.com/specimen/Roboto/license?categoryFilters=Sans+Serif:%2FSans%2F*) as an editor font designed by Christian Robertson, ParaType, Font Bureau.

### License
The bouquet editor and runtime are licensed under the MIT License. See [LICENSE.txt](./LICENSE.txt) for more information.

bouquet uses several internal libraries for rendering, file-reading, editor-ui and window management. All those libraries are embedded into the project and available in the [vendor](./vendor/) folder. See credits for more information about the licensing of external tools.