# GB Game Engine v2.0

A small library (not really a game engine) for making games in [C3](https://c3-lang.org/)!
It's built on top of [Raylib](https://www.raylib.com/), so you can benefit from it too.

It's inspired by Raylib itself, Scratch and the Godot Game Engine.

> [!NOTE]
> I am not a good programmer. I'm making this for learning!
> Also, no AI was used here.

----------

## Provided stuff

The GB Game Engine v2.0 provides:
- **Animated Sprites** (spritesheet-based)
- **Simple collisions**
- **A small text engine**
- Other useful utilities

The tile version, built on the above, will also have:
- One or more tile layers, with a main one
- Sprite type, which can interact with the tiles

## Example program

```C3
import gb;
import rl;

fn void main()
{
    gb::init("GB Game Engine v2.0 shocase");

    Text dialog = {
        .size = 48,
        .position = (Vector2){ 40, 256 },
        .hue = rl::Hue.WHITE,
        .nameHue = rl::Hue.GOLD,
        .font = rl::loadFont("assets/GB font 2.1.ttf"),
    };

    while (gb::running)
    {
        gb::draw();
        {
            dialog.print("HELLO! I'M BOB.", "BOB");
        }
        gb::endDraw();
    }
    gb::close();
}
```


----------

## Dependencies

Only Raylib and a C3 compiler (c3c) are required.

For example, to install them on Arch Linux system-wide:
```sh
sudo pacman -S --needed raylib c3c
```

> [!NOTE]
> For other operating systems, read and follow the installation guides: [Raylib](https://github.com/raysan5/raylib#installing-and-building-raylib-on-multiple-platforms) and [c3c](https://c3-lang.org/getting-started/prebuilt-binaries/).
> Raylib also has a simple [installer](https://raysan5.itch.io/raylib/purchase?popup=1) for Windows.

If you want to use the same Raylib C3 bindings as I do, [here's the repo](https://github.com/caeyaan/raylib-c3).


## About the name choice

Why the name "GB Game Engine v2.0", especially since it's not a game engine?

Well, because it's the successor to its [Scratch](https://scratch.mit.edu/projects/1276794622/) version. Calling it a "scratch library" would have sounded pretty weird!

----------

> [!WARNING]
> Currently the projects won't be built for Windows: i don't want to install proprietary MSVC.
> So i'll use Tauri -> https://tauri.app/start/
> By compiling to WASM (should be doable) and using the Tauri thing, the final app should still come out pretty small and run on Windows.
> Actually this thing exists too: mingw-w64-clang-x86_64-c3c
> We'll see anyways.
