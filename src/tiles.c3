module tiles;
import gb;
import rl;

// This module will be, in the future, for tiles and sprites that interact with tiles.

struct Sprite
{
    int health;
    char* name;
    Hitbox hitbox;
    AnimatedSprite visual;
}
