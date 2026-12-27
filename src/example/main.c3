import gb;
import rl;
import tiles;

TileMap tileLayer2 = tiles::DEFAULT_TILEMAP;

fn void main()
{
    gb::window = { .width = 1200, .height = 750 };
    rl::setConfigFlags(ConfigFlags.WINDOW_RESIZABLE);
    gb::init("GB Game Engine v2.0 showcase");
    defer gb::close();

    Music mainTheme = rl::loadMusicStream("assets/I AM Your Neighbor.mp3");
    defer rl::unloadMusicStream(mainTheme);
    rl::playMusicStream(mainTheme);

    Text dialog = {
        .size = 48,
        .position = (Vector2){ 40, 256 },
        .hue = rl::Hue.WHITE,
        .nameHue = rl::Hue.GOLD,
        .font = rl::loadFont("assets/GB font 2.1.ttf"),
    };
    defer rl::unloadFont(dialog.font);

    Sprite bob = gb::DEFAULT_SPRITE;
    bob.visual.anim = {
        .first = 1,
        .last = 4,
        .current = 0,
        .speed = 0.2,
        .durationleft = 0.2,
        .type = AnimationType.REPEATING,
        .realFrameSize = { 16, 32 },
        .framesPerRow = 5,
    };
    bob.visual.scale = { 16, 16 };
    bob.visual.texture = rl::loadTexture("assets/Bob.png");
    defer rl::unloadTexture(bob.visual.texture);


    tileLayer2.tileset = rl::loadTexture("assets/tiles.png");
    tileLayer2.properties.scale = { 16, 16 };
    tileLayer2.properties.anim.framesPerRow = 14;
    defer rl::unloadTexture(tileLayer2.tileset);
    tileLayer2.init();


    Timer bobFlipTimer;
    bobFlipTimer.start(4.8);
    Timer dash;

    Camera2D camera = {
        .rotation = 0.0f,
        .zoom = 0.6,
    };

    while (gb::running)
    {
        tileLayer2.update();
        bob.updateProperties();

        if (rl::isKeyPressed(rl::Key.F)) rl::toggleFullscreen();

        if (rl::isKeyPressed(rl::Key.SPACE) && dash.isOver())
        {
            bob.speed.x += 148f * //
            ((float)rl::isKeyDown(Key.D) - (float)rl::isKeyDown(Key.A));
            bob.speed.y += 116f * //
            ((float)rl::isKeyDown(Key.S) - (float)rl::isKeyDown(Key.W));
            dash.start(0.5);
        }
        bob.speed.x *= 0.79;
        bob.speed.y *= 0.79;

        if (rl::isKeyDown(rl::Key.W)) bob.speed.y -= 2f;
        if (rl::isKeyDown(rl::Key.A)) bob.speed.x -= 2f;
        if (rl::isKeyDown(rl::Key.S)) bob.speed.y += 2f;
        if (rl::isKeyDown(rl::Key.D)) bob.speed.x += 2f;

        if (bobFlipTimer.isOver())
        {
            bob.visual.flip.x *= -1;
            bobFlipTimer.start(0.2);
        }

        gb::draw();
        {
            camera.offset = {
                rl::getScreenWidth() / 2f - 70f,
                rl::getScreenHeight() / 2f - 150f,
            };

            gb::inView(camera, bob.visual.position);
            {
                tileLayer2.draw();

                bob.visual.draw();
            }
            gb::endView();

            dialog.print("HELLO! I'M BOB.", "BOB");
        }
        gb::endDraw();

        rl::updateMusicStream(mainTheme);
    }
}
