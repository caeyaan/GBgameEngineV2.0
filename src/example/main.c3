import gb;
import rl;
import tiles;

TileMap tileLayer2 = tiles::DEFAULT_TILEMAP;

fn void main()
{
    gb::window = { .width = 800, .height = 500 };
    rl::setConfigFlags(ConfigFlags.WINDOW_RESIZABLE);
    gb::init("GB Game Engine v2.0 shocase");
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

    AnimatedSprite bob = gb::DEFAULT_ANIMATED_SPRITE;
    bob.anim = {
        .first = 1,
        .last = 4,
        .current = 0,
        .speed = 0.2,
        .durationleft = 0.2,
        .type = AnimationType.REPEATING,
        .realFrameSize = { 16, 32 },
        .framesPerRow = 5,
    };
    bob.scale = { 16, 16 };
    bob.texture = rl::loadTexture("assets/Bob.png");
    defer rl::unloadTexture(bob.texture);


    tileLayer2.tileset = rl::loadTexture("assets/tiles.png");
    tileLayer2.properties.scale = { 16, 16 };
    tileLayer2.properties.anim.framesPerRow = 14;
    defer rl::unloadTexture(tileLayer2.tileset);
    tileLayer2.init();


    Timer bobFlipTimer;
    bobFlipTimer.start(4.8);
    Vector2 bobSpeed = {};

    Camera2D camera = {
        .rotation = 0.0f,
        .zoom = 0.6,
    };

    while (gb::running)
    {
        tileLayer2.update();

        if (rl::isKeyPressed(rl::Key.F)) rl::toggleFullscreen();

        if (rl::isKeyDown(rl::Key.SPACE))
        {
            bobSpeed.x += 2.4f * //
            ((float)rl::isKeyDown(Key.D) - (float)rl::isKeyDown(Key.A));
            bobSpeed.y += 1.6f * //
            ((float)rl::isKeyDown(Key.S) - (float)rl::isKeyDown(Key.W));
        }

        bob.position.x += bobSpeed.x;
        bob.position.y += bobSpeed.y;
        bobSpeed.x *= 0.89;
        bobSpeed.y *= 0.89;

        if (rl::isKeyDown(rl::Key.W)) bob.position.y -= 10;
        if (rl::isKeyDown(rl::Key.A)) bob.position.x -= 10;
        if (rl::isKeyDown(rl::Key.S)) bob.position.y += 10;
        if (rl::isKeyDown(rl::Key.D)) bob.position.x += 10;

        if (bobFlipTimer.isOver())
        {
            bob.flip.x *= -1;
            bobFlipTimer.start(0.2);
        }

        gb::draw();
        {
            camera.offset = {
                rl::getScreenWidth() / 2f - 70f,
                rl::getScreenHeight() / 2f - 150f,
            };

            gb::inView(camera, bob.position);
            {
                tileLayer2.draw();

                bob.draw();
            }
            gb::endView();

            dialog.print("HELLO! I'M BOB.", "BOB");
        }
        gb::endDraw();

        rl::updateMusicStream(mainTheme);
    }
}
