### File Structure

Knowing the file structure is not necessary for using it with the related functions, but the full spec in C3 style is below if you're curious.

```C3
struct gbTilesLevelFile {
    char[3] signature;
    char version;
    char[4] gridSizeX;
    char[4] gridSizeY;
    char[] grid;
}
```

* `signature` must be hex `01` followed by chars `'GB'`[^1].
* `version` identifies the current version. The version changes when breaking changes to the file format's interpretations happen, so you should prefer not to touch it. For the above file structure it's **0**.


[^1]: The 1 indicates that this is the file for the **first** GB engine extension. If this file format was for *core* it would be 0, and so on
