module tiles;
import gb;
import rl;
import std::math::random;
import std::io::file;


// You never escape libc
typedef File = void;
extern fn File* fopen(char* pathname, char* mode);
extern fn int fclose(File* stream);
extern fn usz fwrite(void* ptr, usz size, usz nmemb, File* stream);
extern fn usz fread(void* ptr, usz size, usz nmemb, File* stream);


// This module will be, in the future, for tiles and sprites that interact with tiles.
// NOTE: The idea is that Tiles, TilesSprite etc should work both:
// - With a scrolling platformer view (e.g. Super Mario)
// - With a top-down view (e.g. Undertale and other RPGs)
// All with this single `tiles` module!!

// WARNING: change MAX_GRID_SZ based on your needs.
// 64*36 should be enough even for high resolutions,
// in fact you might want to lower it down if you
// have more than a single `TileMap`.
const IVector2 MAX_GRID_SZ = { 65, 37 };
// do remember to add 1 to your desired numbers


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

// you shouldn't use the Tile struct itself.

struct Tile
{
    TileType type;
    Vector2 position;
    Vector2 scale;
    Vector2 flip;
    Color tint;
    Hitbox hitbox;
    AnimationIndex anim;
}

fn void Tile.updateAnim(Tile* s)
{
    s.anim.durationleft -= rl::getFrameTime();

    if (s.anim.durationleft <= 0)
    {
        s.anim.durationleft = s.anim.speed;
        s.anim.current++;

        if (s.anim.current > s.anim.last)
        {
            switch (s.anim.type)
            {
                case AnimationType.REPEATING:
                    s.anim.current = s.anim.first;
                    break;
                case AnimationType.ONESHOT:
                    s.anim.current = s.anim.last;
                    break;
            }
            // repeating
        }
    }
}

fn Rectangle Tile.getFrame(Tile* s)
{
    int x = (int)s.anim.current % s.anim.framesPerRow * (int)s.anim.realFrameSize.x;
    int y = (int)s.anim.current / s.anim.framesPerRow * (int)s.anim.realFrameSize.y;

    return (Rectangle){ (float)x, (float)y, s.flip.x * s.anim.realFrameSize.x, s.flip.y * s.anim.realFrameSize.y };
}

fn void Tile.draw(Tile* s, Texture2D texture)
{
    s.updateAnim();

    rl::drawTexturePro(
        texture,
        s.getFrame(), // source
        (Rectangle){
            s.position.x,
            s.position.y, // destination
            s.anim.realFrameSize.x * s.scale.x,
            s.anim.realFrameSize.y * s.scale.y
        },
        (Vector2){ 0, 0 },
        0.0f,
        s.tint,
    );
}

const Tile DEFAULT_TILE = {
    .type = TileType.SOLID,
    .position = { 0, 0 },
    .scale = { 1, 1 },
    .flip = { 1, 1 },
    .tint = rl::Hue.WHITE,
    .anim = gb::DEFAULT_ANIM,
    .hitbox = gb::DEFAULT_HITBOX,
};


// actual tilemap you use

struct TileMap
{
    Vector2 gridSize;
    Tile properties; // Default tile properties
    char[MAX_GRID_SZ.x* MAX_GRID_SZ.y] source; // source
    Tile[MAX_GRID_SZ.x][MAX_GRID_SZ.y] tiles;
    Texture2D tileset;
}


fn void TileMap.init(TileMap* s)
{
    for (int x = 0; x < s.gridSize.x; x++)
    {
        for (int y = 0; y < s.gridSize.y; y++)
        {
            // TODO: Make this read source level instead of random:
            s.source[x * (int)s.gridSize.y + y] = (char)random::rand_in_range(0, 7);
        }
    }
}


fn void TileMap.update(TileMap* s)
{
    for (int x = 0; x < s.gridSize.x; x++)
    {
        for (int y = 0; y < s.gridSize.y; y++)
        {
            // works!
            s.tiles[x][y] = s.properties; // this, essentially.
            s.tiles[x][y].position = (Vector2){
                x * s.properties.anim.realFrameSize.x * s.properties.scale.x,
                y * s.properties.anim.realFrameSize.x * s.properties.scale.y,
            };

            s.tiles[x][y].anim.current = s.source[x * (int)s.gridSize.y + y];
            //s.tiles[x][y].anim.current = x + y; // smoll tiles effect
        }
    }
}

fn void TileMap.draw(TileMap* s)
{
    for (int x = 0; x < s.gridSize.x; x++)
    {
        for (int y = 0; y < s.gridSize.y; y++)
        {
            s.tiles[x][y].draw(s.tileset);
        }
    }
}


// works!
fn bool TileMap.save(TileMap* s, String filename)
{
    File* fp = fopen(filename, "wb");
    defer fclose(fp);

    if (fp == null) return false;
    fwrite(s, TileMap::size, 1, fp);

    return true;
}

// NOTE: this can be used to load most tilemap info,
// *except* for the tilesheet texture. Load that manually
fn bool TileMap.load(TileMap* s, String filename)
{
    File* fp = fopen(filename, "rb");
    defer fclose(fp);

    if (fp == null) return false;
    fread(s, TileMap::size, 1, fp);

    return true;
}


/* * * * * * * *
 * TilesSprite *
 * * * * * * * */

struct TilesSprite
{
    float rotation;
    Vector2 position;
    Vector2 speed;
    Hitbox hitbox;
    AnimatedSprite visual;
}


fn void TilesSprite.updateProperties(TilesSprite* s)
{
    s.position = gb::addVec2(s.position, s.speed);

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

// TODO: Draw Tiles and updating camera


/* * * * * * * * * * * * *
 * Default Types Values  *
 * * * * * * * * * * * * */

const TileMap DEFAULT_TILEMAP = {
    .gridSize = { 17, 10 },
    .properties = DEFAULT_TILE,
};
