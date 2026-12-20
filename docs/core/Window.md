# Window

**Optional** methods and properties for managing the window.

## Properties

```C3
bool        running;        // Optional bool, updated 
float       y;              // y
```

## Methods

```C3
Vector2     addVec2(Vector2 a, Vector2 b);      // compute a + b
```

## Example

```C3
Vector2 a = { 1, 2 };
Vector2 b = { 3, 4 };
Vector2 sum = addVec2(a, b); // { 4, 6 }
```

[(Go back to index)](index.md)
