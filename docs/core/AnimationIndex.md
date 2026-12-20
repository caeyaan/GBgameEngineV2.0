# AnimationIndex

This type is not intended for being used by itself, but rather to be a part of an **AnimatedSprite**.
You generally shouldn't declare one esplicity, unless you want to define a constant template or make you own AnimatedSprite-like type.

## Enum

```C3
enum AnimationType
{
    REPEATING,      // loops the animation
    ONESHOT         // plays the animation once
}
```

## Properties

```C3
int             first;                  // First frame of an animation 
int             last;                   // Last frame of an animation
int             current;                // Current frame
int             framesPerRow;           // Frames per row in the spritesheet
float           speed;                  // Time each frame takes in seconds
float           durationleft;           // time until next frame in seconds. Ignore this one
Vector2         realFrameSize;          // Each frame's size in pixels, on the spritesheet
AnimationType   type;                   // either REPEATING or ONESHOT
```

## Methods

```C3
void        .start(double time)     // start timer that lasts n seconds
bool        .isOver()               // returns true if timer is over
double      .getDelta()             // get time passed since timer started
```

## Declaration example

Again, using it is not recommended, and you are better off just declaring the whole AnimatedSprite instead.

```C3
AnimationIndex someAnimation = {
    .first = 1,                         // loops from frame 1
    .last = 3,                          // repeat until frame 3
    .current = 0,                       // start at frame zero
    .speed = 0.2,
    .durationleft = 0.2,                // on declaration, set to the animation speed; ignore durationleft afterwards
    .type = AnimationType.REPEATING;
    .realFrameSize = { 16, 32 },
    .framesPerRow = 1,
};
```

One thing you might want instead is having multiple AnimationIndex variables for a sprite such as the Player, and then setting the Player's current animation to one of them:

```C3
const AnimationIndex playerAnimationWalking = { ... };
const AnimationIndex playerAnimationRunning = { ... };

player.visual.anim = playerAnimationWalking; // Sprite.visual.anim is an AnimationIndex
```
