import gb;
import rl;

fn void main()
{
    gb::init("GB Game Engine v2.0 shocase");
    rl::toggleFullscreen();

    Text dialog = {
        .size = 48,
        .pos = (Vector2){ 40, 256 },
        .hue = rl::Hue.WHITE,
        .nameHue = rl::Hue.GOLD,
        .font = rl::loadFont("assets/GB font 2.1.ttf"),
    };
    defer rl::unloadFont(dialog.font);
    AnimatedSprite bob = gb::DEFAULT_ANIMATED_SPRITE;
    bob.anim.realFrameSize = { 16, 32 };
    bob.anim.framesPerRow = 4;
    bob.scale = { 100, 100 };
    bob.pos = { 400, -180 };
    bob.flip.x = -1;
    bob.texture = rl::loadTexture("assets/Bob.png");
    defer rl::unloadTexture(bob.texture);

    while (gb::running)
    {
        gb::draw();
        {
            bob.draw();
            dialog.print("HELLO! I'M BOB.", "BOB");
        }
        gb::endDraw();
    }
    gb::close();
}
