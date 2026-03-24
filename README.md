# HaxeFlixel Metroidvania Boilerplate

A HaxeFlixel-based boilerplate for developing 2D metroidvania games. This project includes a basic player character with movement and jumping mechanics, level integration with LDtk, and a modular architecture for easy expansion.

## Features

- **HaxeFlixel Framework**: Cross-platform 2D game engine
- **LDtk Integration**: Level editing with the LDtk map editor
- **Player Movement**: Basic platformer controls (WASD/Arrows + Space)
- **Animation System**: Sprite animation. Recommend using Aseprite for sprite work
- **Cross-Platform Builds**: Compile to HTML5, HashLink (native), Neko, and Flash
- **Asset Organization**: Structured folders for images, music, sounds, and level data

## Quick Start

### Prerequisites

- [HaxeFlixel](https://haxeflixel.com/)
- [LDtk](https://ldtk.io/)
- [Vscode](https://code.visualstudio.com/)
- [Haxe Extension Pack](https://marketplace.visualstudio.com/items?itemName=vshaxe.haxe-extension-pack)

### Installation
- Follow the HaxeFlixel getting started [here](https://haxeflixel.com/documentation/install-haxeflixel/)
- Download [LDtk](https://ldtk.io/download/) for level editing

### Building & Running

**Build for HTML5 (web):**
```bash
lime test html5
```

**Build for HashLink (native, fastest for development):**
```bash
lime test hl
lime test hl -debug // shows debug info
```

## Project Structure

```
source/
├── Main.hx           # Game entry point
├── AssetPaths.hx     # Asset path constants (auto-generated)
├── PlayState.hx      # Main game state/level
├── Player.hx         # Player character logic
├── LdtkProject.hx    # Level data integration
└── [Add subsystems here, e.g., UI, enemies, items, etc.]

assets/
├── data/             # LDtk level files
├── images/           # Sprites and graphics
├── music/            # Background music
└── sounds/           # Sound effects

export/              # Build artifacts (ignored by git)
```

## Customization

### Creating New Levels

1. Open `assets/data/gridvania_demo.ldtk` in [LDtk](https://ldtk.io/)
2. Design your level using LDtk's tools
3. Export and reference in `PlayState.hx`

### Modifying Player Controls

Edit `Player.hx` to adjust:
- Movement speed
- Jump velocity
- Animation timings
- Input keys

### Adding Enemies & Hazards

Create new classes in `source/` (e.g., `Enemy.hx`, `Hazard.hx`) and add them to your PlayState.

### Changing Game Assets

Replace files in `assets/` directories:
- Images: Use Aseprite for pixel art (.aseprite source included)
- Music/Sounds: Place audio files in respective directories
- Levels: Create/edit in LDtk

## Development Tools

- **Code Editor**: Visual Studio Code with Haxe support
- **Level Editor**: [LDtk](https://ldtk.io/)
- **Sprite Editor**: [Aseprite](https://www.aseprite.org/)
- **Build System**: Lime/OpenFL

## Tips

- Use `lime test hl -debug` for fast iteration with debugging
- Check `Project.xml` to customize build settings
- Assets are automatically copied to the correct export folder
- Run `lime clean` if you encounter build caching issues

## License

MIT License © 2026

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

## Resources

- [HaxeFlixel Documentation](https://haxeflixel.com/documentation/)
- [LDtk Map Editor](https://ldtk.io/)
- [Haxe Language](https://haxe.org/)
- [OpenFL/Lime Docs](https://lime.openfl.org/)

---

