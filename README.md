# GB Game Engine v2.0

A small library (not really a game engine) for making games in C3!
It's built on top of Raylib, so you can benefit from it too.

It's inspired by Raylib itself, Scratch and the Godot Game Engine.

The GB Game Engine v2.0 supports (not yet):
- Animated Sprites, from an atlas
- Simple collisions
- A small text engine
- Simple "point at" functionality

The tile version, built on the above, will also have:
- One or more tile layers, with a main one
- Sprite type, which can interact with the tiles

----------

## Example program

```C3
import gb;
import rl;

fn void main()
{
    gb::init("GB Game Engine v2.0 shocase");
    rl::toggleFullscreen();

    Text dialog = {
        .size = 48,
        .pos = (Vector2){ 40, 256 },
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

Note that:
* `gb::running`
* `gb::draw()`
* `gb::endDraw()`

Exist solely to make the code more cohesive (and clear the screen automatically in the case of `draw()`), but you can just use the Raylib counterparts.


## Name choice

Why the name "GB Game Engine v2.0", especially since it's not a game engine?

Well, because it's the successor to its [Scratch](https://scratch.mit.edu/projects/1276794622/) version. Calling it a "scratch library" would have sounded pretty weird!
