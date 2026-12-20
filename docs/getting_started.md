# Getting Started

* [See all the types](types/index.md)
* [See all the examples](examples/index.md)
* [See the architexture](architexture.md)

## Brief Installation guide

Just copy the files in `src/` to your C3 project (except for the example `src/main.c3`). You'll end up with this file structure:
```sh
src/
├── core.c3
├── raylib.c3 # raylib bindings
└── tiles.c3
```

Then in your code:
```C3
module Something;

import gb; // core
import rl; // raylib bindings
import tiles;
```

And you can use the library!
