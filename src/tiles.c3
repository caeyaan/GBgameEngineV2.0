module tiles;
import gb;
import rl;

// This module will be, in the future, for tiles and sprites that interact with tiles.
// NOTE: The idea is that Tiles, TilesSprite etc should work both:
// - With a scrolling platformer view (e.g. Super Mario)
// - With a top-down view (e.g. Undertale and other RPGs)
// All with this single `tiles` module!!


const int MAX_TILES_ON_SCREEN = 4096; // WARNING: change this based on your needs


/* * * * *
 * Tiles *
 * * * * */

constdef TileType
{
    AIR,
    DOOR,
    INTERACTABLE,
    WATER,
    LADDER,
    STAIR,
    SOLID,
    // add your own!
}

struct Tile
{
    TileType type;
    Vector2 position;
    Vector2 scale;
    Vector2 flip;
    Hitbox hitbox;
    AnimationIndex anim;
}

struct TileMap
{
    Vector2 gridSize;
    Tile[MAX_TILES_ON_SCREEN] tiles;
    Texture2D tileset;
}

fn void TileMap.update(TileMap* s) {}
fn void TileMap.draw(TileMap* s) {}


/* * * * * * * *
 * TilesSprite *
 * * * * * * * */

struct TilesSprite
{
    float rotation;
    Vector2 position;
    Vector2 speed; // not in Sprite
    Hitbox hitbox;
    AnimatedSprite visual;
}


fn void TilesSprite.updateProperties(TilesSprite* s)
{
    s.position = gb::addVec2(s.position, s.velocity);

    s.hitbox = {
        .rotation = s.rotation + s.hitbox.rotationOffset,
        .shape = (Rectangle){
            .x = s.position.x + s.hitbox.positionOffset.x,
            .y = s.position.y + s.hitbox.positionOffset.y,
        },
    };
    s.visual = {
        .rotation = s.rotation + s.visual.rotationOffset,
        .position = gb::addVec2(s.position, s.visual.positionOffset),
    };
}

// TODO: Tile type

// TODO: Camera type

// TODO: Draw Tiles and updating camera
