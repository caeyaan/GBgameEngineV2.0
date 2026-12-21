# Text

A small text engine is provided, thought without text animations. The `Text` type is used for displaying any string on screen with a font.

It displays both a normal text and a "**name**" label text above it. The label one is optional and doesn't have many customization options, so consider making another `Text` variable for it instead.

## Properties

```C3
int         size;           // Font size. Prefer multples of 8
Vector2     position;       // Position of the first character of normal text
Color       hue;            // Color of the normal text
Color       nameHue;        // Color of the name label text
char*       name;           // Name label contents
char*       text;           // Normal text contents
Font        font;           // Font, used for both texts
```

## Methods

```C3
void        .print(char* text = "", char* name = "")
```

With `.print()` you can ommit one or two arguments, so the following usages are valid:

```C3
// Text dialog;
dialog.print("Hello!", "Bob");      // print and update both text and name
dialog.print("+50 hp")              // print and update text only;
dialog.print();                     // print nothing (clear screen)
```

Each `.print()` updates the text and name to the strings you passed, *only if* they're non-empty.

For example:
```C3
dialog.text = "foo";
dialog.print("baz");
puts(dialog.text);                  // prints "baz"
```


## Usage example

```C3
Text dialog = DEFAULT_TEXT;
dialog.font = rl::loadFont("assets/font.ttf");

while (gb::running)
{
    gb::draw();
    dialog.print("Hello, world!");
    gb::endDraw();
}
```
