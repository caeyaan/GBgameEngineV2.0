module gb;
import rl;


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
    return (rl::getTime() - s.lifetime);
}


/* * * * * *
 * Sprites *
 * * * * * */
enum AnimationType
{
    REPEATING,
    ONESHOT
}

struct AnimationIndex
{
    int first, last, cur;
    float speed, durationleft;
    Texture2D atlas;
    AnimationType type;
}

struct AnimatedSprite
{
    float rotation;
    Vector2 pos;
    Vector2 speed;
    Vector2 scale;
    Vector2 flip;
    AnimationIndex atlas;
    Texture2D source;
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
