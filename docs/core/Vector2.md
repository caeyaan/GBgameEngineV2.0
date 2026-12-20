# Vector2

Just the builtin Raylib Vector2 type, with a single new method.

## Properties

```C3
float       .x;     // x
float       .y;     // y
```

## Methods

```C3
Vector2     addVec2(Vector2 a, Vector2 b);      // compute a + b
```

## Usage example

```C3
Vector2 a = { 1, 2 };
Vector2 b = { 3, 4 };
Vector2 sum = addVec2(a, b); // { 4, 6 }
```

[(Go back to index)](index.md)
