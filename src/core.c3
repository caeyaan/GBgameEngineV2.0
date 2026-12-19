module gb;
import rl;
import std::io;


/* * * * * * * * * * *
 * Simple Utilities  *
 * * * * * * * * * * */

struct Timer
{
    double beginTime;
    double lifetime;
}

fn void Timer.start(Timer* s, double time)
{
    s.beginTime = rl::getTime();
    s.lifetime = time;
}

fn bool Timer.isOver(Timer* s)
{
    return (s.lifetime + s.beginTime) < rl::getTime();
}

fn double Timer.getDelta(Timer* s)
{
    return (rl::getTime() - s.beginTime);
}


/* * * * * * * * * * *
 * Animated Sprites  *
 * * * * * * * * * * */

enum AnimationType
{
    REPEATING,
    ONESHOT
}

struct AnimationIndex
{
    int first, last, current;
    int framesPerRow;
    float speed, durationleft;
    Vector2 realFrameSize; // in pixels. Example: 16 * 16
    AnimationType type;
}

struct AnimatedSprite
{
    float rotation;
    Vector2 pos;
    Vector2 scale;
    Vector2 flip;
    AnimationIndex anim;
    Texture2D texture;
}


fn void AnimatedSprite.update(AnimatedSprite* s)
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

fn Rectangle AnimatedSprite.getFrame(AnimatedSprite* s)
{
    int x = (int)s.anim.current % s.anim.framesPerRow
        * (int)s.anim.realFrameSize.x;
    int y = (int)s.anim.current / s.anim.framesPerRow
        * (int)s.anim.realFrameSize.y;

    return (Rectangle){
        (float)x, (float)y, s.flip.x * s.anim.realFrameSize.x,
        s.flip.y * s.anim.realFrameSize.y
    };
}

fn void AnimatedSprite.draw(AnimatedSprite* s)
{
    s.update();

    rl::drawTexturePro(
        s.texture,
        s.getFrame(), // source
        (Rectangle){
            s.pos.x,
            s.pos.y, // destination
            s.anim.realFrameSize.x * s.scale.x,
            s.anim.realFrameSize.y * s.scale.y
        },
        (Vector2){
            0, 0
        }, // sprite anchor position (0,0 = top left) for drawing other pixels
        s.rotation,
        rl::Hue.WHITE
    );
}


/* * * * * *
 * Hitbox  *
 * * * * * */

alias Hitbox = Rectangle;

fn bool Hitbox.isTouching(Hitbox s, Hitbox, Hitbox otherHitbox)
{
    return rl::checkCollisionRecs(s, otherHitbox);
}

struct SimpleSprite
{
    Hitbox hitbox;
    AnimatedSprite visual;
}


/* * * * * * * *
 * Text Engine *
 * * * * * * * */

struct Text
{
    int size;
    Vector2 pos;
    Color hue;
    Color nameHue;
    char* name;
    char* text;
    Font font;
}

fn void Text.print(Text* s, char* text = "", char* name = "")
{
    if (*text) s.text = text;
    rl::drawTextEx(s.font, s.text, s.pos, s.size, 0, s.hue);

    // optional name
    if (!*name) return;
    s.name = name;
    rl::drawTextEx(
        s.font,
        s.name,
        (Vector2){
            s.pos.x,
            s.pos.y - 1.5f * s.size,
        },
        1.5f * s.size,
        0,
        s.nameHue
    );
}


/* * * * * *
 * Window  *
 * * * * * */

bool running = false;
struct Window
{
    int width;
    int height;
}
Window window = { .width = 800, .height = 450 };


// the drawing functions are entirely optional,
// they just make the code look more cohesive
fn void draw()
{
    rl::beginDrawing();
    rl::clearBackground(rl::getColor(0x1F1F1FFF));
}
fn void endDraw()
{
    rl::endDrawing();
    running = !rl::windowShouldClose();
}


fn void init(char* name)
{
    rl::initWindow(window.width, window.height, name);
    rl::initAudioDevice();

    // default choices are made to avoid beginner headaches
    rl::setExitKey(rl::Key.KEY_NULL);
    rl::setTargetFPS(60);
    running = true;
}


fn void close()
{
    rl::closeAudioDevice();
    rl::closeWindow();
    running = false;
}


/* * * * * * * * * * * * *
 * Default Struct Values *
 * * * * * * * * * * * * */

const AnimationIndex DEFAULT_ANIM = {
    .first = 0,
    .last = 0,
    .current = 0,
    .speed = 0.2,
    .durationleft = 0.2,
    .type = AnimationType.REPEATING,
    .realFrameSize = { 16, 16 },
    .framesPerRow = 1,
};

const AnimatedSprite DEFAULT_ANIMATED_SPRITE = {
    .rotation = 0.0f,
    .pos = (Vector2){ 0, 0 },
    .scale = (Vector2){ 1.0f, 1.0f },
    .flip = (Vector2){ 1, 1 },
    .anim = DEFAULT_ANIM
    // You should load the texture
};


const Text DEFAULT_TEXT = {
    .size = 48,
    .pos = (Vector2){ 40, 40 },
    .hue = rl::Hue.WHITE,
    .nameHue = rl::Hue.GOLD,
    // you set these:
    //.name,
    //.text,
    //.font,
};
