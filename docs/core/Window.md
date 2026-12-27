# Window

**Optional** methods and properties for managing the window.

## Properties

```C3
int         .width;
int         .height;
```

## Global variables

```C3
bool        running;        // Track whether window should close or not.
Window      window;         // The program's window.
```

## Global functions

```C3
void        init(char* name);       // initialize window and services
void        close();                // close everything initialized by `init()`
void        draw();                 // begin drawing mode and clear background
void        endDraw();              // end drawing and update `running`
```

`init()` also changes the directory to the application directory.

----------

## Usage example

```C3
fn void main()
{
    gb::window = { .width = 800, .height = 600 };
    gb::init("Game");
    while (gb::running)
    {
        // update stuff
        gb::draw();
            // draw stuff
        gb::endDraw();
    }
    gb::close();
}
```
