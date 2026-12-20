module tiles;
import gb;
import rl;

// This module will be, in the future, for tiles and sprites that interact with tiles.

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
