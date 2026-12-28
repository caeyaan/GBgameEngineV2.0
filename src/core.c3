module gb;
import rl;
import std::io;

// NOTE: The `core` is currently finished;
// I'll see in the future if I'll implement `look at` funcionality


/* * * * * * * * * * *
 * Simple Utilities  *
 * * * * * * * * * * */

struct IVector2
{
    int x;
    int y;
}

fn Vector2 addVec2(Vector2 a, Vector2 b)
{
    return { a.x + b.x, a.y + b.y };
}


//  Timer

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


// State

struct State
{
    bool value;
    bool prevValue;
    Timer timer;
}


fn void State.update(State* s)
{
    s.prevValue = s.value;
}

fn bool State.becameTrue(State* s)
{
    return ((s.value == true) && (s.prevValue == false));
}

fn bool State.becameFalse(State* s)
{
    return ((s.value == false) && (s.prevValue == true));
}

fn bool State.changed(State* s)
{
    return s.value != s.prevValue;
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
    float rotationOffset;
    float rotation;
    Vector2 positionOffset;
    Vector2 position;
    Vector2 scale;
    Vector2 flip;
    Color tint;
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
    int x = (int)s.anim.current % s.anim.framesPerRow * (int)s.anim.realFrameSize.x;
    int y = (int)s.anim.current / s.anim.framesPerRow * (int)s.anim.realFrameSize.y;

    return (Rectangle){ (float)x, (float)y, s.flip.x * s.anim.realFrameSize.x, s.flip.y * s.anim.realFrameSize.y };
}

fn void AnimatedSprite.draw(AnimatedSprite* s)
{
    s.update();

    rl::drawTexturePro(
        s.texture,
        s.getFrame(), // source
        (Rectangle){
            s.position.x,
            s.position.y, // destination
            s.anim.realFrameSize.x * s.scale.x,
            s.anim.realFrameSize.y * s.scale.y
        },
        (Vector2){ 0, 0 }, // sprite anchor position (0,0 = top left) for drawing other pixels
        s.rotation,
        s.tint
    );
}


/* * * * * *
 * Hitbox  *
 * * * * * */

struct Hitbox
{
    float rotationOffset;
    float rotation;
    Vector2 positionOffset;
    Rectangle shape; // Hitbox position is this Rectangle's x and y
}

fn bool Hitbox.isTouching(Hitbox s, Hitbox, Hitbox otherHitbox)
{
    return rl::checkCollisionRecs(s.shape, otherHitbox.shape);
}

struct Sprite
{
    float rotation;
    Vector2 position;
    Vector2 speed;
    Hitbox hitbox;
    AnimatedSprite visual;
}


fn void Sprite.updateProperties(Sprite* s)
{
    s.position = addVec2(s.position, s.speed);

    s.hitbox = {
        .rotation = s.rotation + s.hitbox.rotationOffset,
        .shape = (Rectangle){
            .x = s.position.x + s.hitbox.positionOffset.x,
            .y = s.position.y + s.hitbox.positionOffset.y,
            .height = s.hitbox.shape.height,
            .width = s.hitbox.shape.width,
        },
        .positionOffset = s.hitbox.positionOffset,
    };
    s.visual = {
        .rotationOffset = s.visual.rotationOffset,
        .rotation = s.rotation + s.visual.rotationOffset,
        .positionOffset = s.visual.positionOffset,
        .position = addVec2(s.position, s.visual.positionOffset),
        .tint = s.visual.tint,
        .anim = s.visual.anim,
        .flip = s.visual.flip,
        .scale = s.visual.scale,
        .texture = s.visual.texture,
    };
}


/* * * * * * * *
 * Text Engine *
 * * * * * * * */

struct Text
{
    int size;
    Vector2 position;
    Color hue;
    Color nameHue;
    char* name;
    char* text;
    Font font;
}

fn void Text.print(Text* s, char* text = "", char* name = "")
{
    if (*text) s.text = text;
    rl::drawTextEx(s.font, s.text, s.position, s.size, 0, s.hue);

    // optional name
    if (*name) s.name = name;
    rl::drawTextEx(
        s.font,
        s.name,
        (Vector2){
            s.position.x,
            s.position.y - 1.5f * s.size,
        },
        1.5f * s.size,
        0,
        s.nameHue
    );
}

/* * * * * * *
 * Camera2D  *
 * * * * * * */

fn void inView(Camera2D cam, Vector2 target)
{
    cam.target = target;
    rl::beginMode2D(cam);
}

fn void endView()
{
    rl::endMode2D();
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

    rl::changeDirectory(rl::getApplicationDirectory());
    rl::changeDirectory("..");

    // default choices are made to avoid beginner headaches
    rl::setExitKey(rl::Key.NULL);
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

const State DEFAULT_STATE = { .value = false, .prevValue = false };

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
    .rotationOffset = 0.0f,
    .rotation = 0.0f,
    .positionOffset = (Vector2){ 0, 0 },
    .position = (Vector2){ 0, 0 },
    .scale = (Vector2){ 1.0f, 1.0f },
    .flip = (Vector2){ 1, 1 },
    .tint = rl::Hue.WHITE,
    .anim = DEFAULT_ANIM
    // You should load the texture
};

const Hitbox DEFAULT_HITBOX = {
    .rotationOffset = 0.0f,
    .rotation = 0.0f,
    .positionOffset = (Vector2){ 0, 0 },
    .shape = (Rectangle){ 0, 0, 40, 40 },
};

const Sprite DEFAULT_SPRITE = {
    .rotation = 0.0f,
    .position = (Vector2){ 0, 0 },
    .speed = (Vector2){ 0, 0 },
    .hitbox = DEFAULT_HITBOX,
    .visual = DEFAULT_ANIMATED_SPRITE,
};


const Text DEFAULT_TEXT = {
    .size = 48,
    .position = (Vector2){ 40, 40 },
    .hue = rl::Hue.WHITE,
    .nameHue = rl::Hue.GOLD,
    // you set these:
    //.name,
    //.text,
    //.font,
};
