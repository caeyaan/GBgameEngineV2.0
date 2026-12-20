# Hitbox

A simple hitbox. It's based on a Raylib Rectangle.

## Properties

```C3
float       rotationOffset;     // Rotation offset from its (optional) "parent" Sprite's rotation; updated in Sprite.updateProperties()
float       rotation;           // Real hitbox rotation
Vector2     positionOffset;     // Position offset from its (optional) "parent" Sprite's position; updated in Sprite.updateProperties()
Rectangle   shape;              // Actual hitbox
```

> [!NOTE]
> The `shape`'s properties follow Raylib's Rectangle structure:
> ```C3
> .x        // The hitbox's x position
> .y        // The hitbox's y position
> .width    // The hitbox's width
> .height   // The hitbox's height
> ```
> Keep that in mind when initializing an hitbox.

## Methods

```C3
bool    .isTouching(Hitbox otherHitbox)     // check if an Hitbox is touching another one.
```

## Usage example

```C3
Hitbox playerHitbox = DEFAULT_HITBOX;
playerHitbox.shape = {
    .x = 200,
    .y = 200,
    .width = 40,
    .height = 60,
};
Hitbox enemyHitbox = DEFAULT_HITBOX;

while (gb::running)
{
    if ( playerHitbox.isTouching(enemyHitbox) ) puts("ded x.x");
}
```
