# State

A special bool-like type you can use for managing game states that require knowing both the **current value** and whether and how **the value changed**.

## Properties

```C3
bool value;
bool prevValue;
Timer timer;
```

The `timer` is just "bundled" for convenience and is not used in the `State` methods.

## Methods

```C3
void        .update()               // Update `prevValue = value;`
bool        .becameTrue()           // returns true if the value just went from false to true
bool        .becameFalse()          // returns true if the value just went from true to false
bool        .changed()              // returns true if the value just changed
```

You should run `.update()` at the end of your game loop.

## Usage example

```C3
State spaceKeyHeld;

while (gb::running)
{
    spaceKeyHeld.value = (bool)rl::isKeyDown(rl::Key.KEY_SPACE);

    if (spaceKeyHeld.becameTrue()) 
    {
        rl::playSound(bip);
        spaceKeyHeld.timer.start(2);
    }

    gb::draw();
    {
        if (spaceKeyHeld.value()) message.print("the space key is indeed being pressed!");
    }
    gb::endDraw();

    spaceKeyHeld.update();
}
```
