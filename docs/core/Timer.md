# Timer

A simple timer type, so you don't have to make one yourself.

## Properties

```C3
double      beginTime;      // No need to set it manually
double      lifetime;       // No need to set it manually
```

## Methods

```C3
void        .start(double time)     // start timer that lasts n seconds
bool        .isOver()               // returns true if timer is over
double      .getDelta()             // get time passed since timer started
```

## Usage example

```C3
Timer bobFlipTimer;
bobFlipTimer.start(5);

while (gb::running)
{
    if (bob.bobFlipTimer.isOver()) puts("The time has come!");
}
```


[(Go back to index)](index.md)
