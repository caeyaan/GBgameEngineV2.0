# AnimatedSprite

A single animated element. The intended "standalone" usage is for visual elements that do not have any hitbox, such as an **UI element** or a **cutscene**.
It is otherwise used within the **Sprite** type.

## Properties

```C3
float           rotationOffset;     // Rotation offset from its (optional) "parent" Sprite's rotation; updated in Sprite.updateProperties()
float           rotation;           // Real AnimatedSprite's rotation
Vector2         positionOffset;     // Position offset from its (optional) "parent" Sprite's position; updated in Sprite.updateProperties()
Vector2         position;           // Real AnimatedSprite's position
Vector2         scale;              // Texture scale (real size is 1.0f)
Vector2         flip;               // Horizontal and vertical texture flip
Color           tint;               // Color tint. Can be used for transparency
AnimationIndex  anim;               // The AnimatedSprite's AnimationIndex
Texture2D       texture;            // Spritesheet source
```

## Methods

```C3
void        .update()       // manually update the AnimatedSprite's current frame
Rectangle   .getFrame()     // manually get the current frame source borders
void        .draw()         // update current frame and draw AnimatedSprite

```
The only one you'll really need is `.draw()`, used inside the drawing loop.

## Usage example

"Standalone":
```C3
AnimatedSprite bob = gb::DEFAULT_ANIMATED_SPRITE;
bob.anim = {
    .speed = 0.2,
    .durationleft = 0.2,
    .realFrameSize = { 16, 32 },
    .framesPerRow = 5,
};
bob.scale = { 10, 10 };
bob.texture = rl::loadTexture("assets/Bob.png");

while (gb::running)
{
    gb::draw();
    {
        bob.draw();
    }
    gb::endDraw();
}
rl::unloadTexture(bob.texture);
```

Using it inside a Sprite instead, it's pretty similiar:
```C3
Sprite bob = gb::DEFAULT_SPRITE;
bob.visual.texture = rl::loadTexture("assets/Bob.png");
// etc.
```
