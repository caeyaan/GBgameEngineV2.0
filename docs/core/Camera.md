# Camera

**Optional** methods and properties for managing the Camera2D in which game sprites are drawn.

Uses Raylib Camera2D.


## Global functions

```C3
void        inView(Camera2D cam, Vector2 target);       // enter Camera2D mode and update target position
void        endView();                                  // end Camera2D mode
```

----------

## Usage example

```C3
Camera2D camera = {
    .rotation = 0.0f,
    .zoom = 0.6,
};
while (gb::running)
{
    gb::draw();
    {
        camera.offset = {
            rl::getScreenWidth() / 2f - 70f,
            rl::getScreenHeight() / 2f - 150f,
        };

        gb::inView(camera, player.position);
        {
            tileLayer.draw();
            player.draw();
        }
        gb::endView();

        text.print("UI SHOULDN'T MOVE WITH THE GAME WORLD!");
    }
    gb::endDraw();
}
```
