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

    while (gb::running)
    {
        gb::draw();
        {
            dialog.print("HELLO! I'M BOB.", "BOB");
        }
        gb::endDraw();
    }
    gb::close();
}
