// SLACK - a short tale about a spaceman, for the Sega Genesis / Mega Drive
//
// How the picture is made
// -----------------------
// Every dot of a background is a number from 0 to 15. A list of colors says what each number looks
// like. The video chip (VDP) keeps both in its own memory and draws the screen from them by itself.
// The game never draws on the screen directly. It only changes what is in the chip's memory:
//
//   the dots     flower_tiles   the pattern itself, a new one about every 45 frames
//   the colors   colors         64 of them, sent on every frame
//   the slides   line_slide     how far each line of the picture is pushed left or right
//   the lifts    column_lift    how far each 16 pixel wide column is pushed up or down
//
// Each frame, frame() works out the new values and puts them in a queue. SYS_doVBlankProcess() then
// waits until the TV has finished the picture, and sends the whole queue in the short gap before the
// next one (V-blank). Nothing is changed while a picture is being drawn.
//
// Some helpers are marked FORCE_INLINE. That only means they are compiled as if they were written out
// where they are used.
//
// The file, from top to bottom: video memory, shared state, color fades, the flower, the plasma,
// the stars, the spaceman, captions, one frame, and then the story, scene by scene.

#include <genesis.h>
#include "data_res.h"
#include "data.h"
#include "sound.h"

// ================================================================================================
//  Video memory: which tile, map or table lives where
// ================================================================================================

// Tile numbers. A tile is 8 x 8 dots and takes 32 bytes.
#define TILE_LETTERS    1
#define TILE_PARTS      97
#define TILE_STAR       TILE_PARTS                  // six small stars
#define TILE_BIG_STAR   (TILE_PARTS + 6)            // one star of 16 x 16 dots
#define TILE_BLACK      (TILE_PARTS + 10)
#define TILE_ROPE       (TILE_PARTS + 11)
#define TILE_GAUGE      (TILE_PARTS + 12)           // nine steps, from empty to full
#define TILE_CRACK      (TILE_PARTS + 21)
#define TILE_PLASMA     (TILE_PARTS + N_SMALL)
#define TILE_MAN        (TILE_PLASMA + 64)          // two buffers of 64 tiles: one shown, one being filled
#define TILE_FLOWER     (TILE_MAN + 128)            // 240 tiles, calculated live
#define TILE_SCENE      (TILE_FLOWER + 240)         // the station and the planet

#if (TILE_SCENE + N_SCENE) > 1536
#error "Out of video memory"
#endif

// Addresses of the tile maps and tables.
#define VRAM_FRONT_MAP      0xC000
#define VRAM_CAPTION_MAP    0xD000
#define VRAM_BACK_MAP       0xE000
#define VRAM_SPRITES        0xF000
#define VRAM_LINE_SLIDES    0xF400

#define PICTURE_LINES       192                     // the caption bar takes up the rest of the screen
#define PICTURE_COLUMNS     20                      // of 16 pixels each

// The two layers, as the slide and lift lists count them. BG_A is in front of BG_B.
enum { FRONT, BACK };

#define TILE(palette, tile)             TILE_ATTR_FULL(palette, FALSE, FALSE, FALSE, tile)
#define TILE_ABOVE_ALL(palette, tile)   TILE_ATTR_FULL(palette, TRUE, FALSE, FALSE, tile)

// Positions and speeds of the spaceman count in 1/65536 of a pixel.
#define PIXELS(n)   ((s32)(n) << 16)

#ifdef AUTOTEST
#define TITLE_TIME 150
#else
#define TITLE_TIME 900
#endif

// ================================================================================================
//  Shared state
// ================================================================================================

enum { SHOW_STARS, SHOW_FLOWER, SHOW_PLASMA, SHOW_WALL };

static u16 background = SHOW_STARS;
static u16 tick;                                    // goes up by one on every frame

static u16 colors[64];                              // on screen now: 4 palettes of 16 colors
static u16 target_colors[64];                       // what they are fading towards
static u16 fade_every;                              // one fade step per this many frames, 0 = no fading

static u16 held;                                    // buttons that are down
static u16 pressed;                                 // buttons that went down on this frame

static s16 line_slide[PICTURE_LINES][2];            // pixels to the right, for each line and layer
static s16 column_lift[PICTURE_COLUMNS][2];         // pixels upwards, for each column and layer
static u16 cloth_ripple;                            // how strongly the painted sky ripples
static s16 station_drift;                           // how far the station has moved off to the left
static s16 shake;                                   // how hard the picture shakes, in pixels

// ================================================================================================
//  Color fades
// ================================================================================================

// A Genesis color is one number, 0000 BBB0 GGG0 RRR0: eight steps each of blue, green and red.
#define RED_BITS        0x00E
#define GREEN_BITS      0x0E0
#define BLUE_BITS       0xE00
#define ONE_RED         0x002
#define ONE_GREEN       0x020
#define ONE_BLUE        0x200

// Moves every color one step closer to its target.
static void fade_colors(void)
{
    if (!fade_every || (tick % fade_every)) return;

    for (u16 i = 0; i < 64; i++)
    {
        const u16 now = colors[i];
        const u16 goal = target_colors[i];
        if (now == goal) continue;

        u16 red = now & RED_BITS;
        u16 green = now & GREEN_BITS;
        u16 blue = now & BLUE_BITS;

        if (red < (goal & RED_BITS)) red += ONE_RED;
        else if (red > (goal & RED_BITS)) red -= ONE_RED;

        if (green < (goal & GREEN_BITS)) green += ONE_GREEN;
        else if (green > (goal & GREEN_BITS)) green -= ONE_GREEN;

        if (blue < (goal & BLUE_BITS)) blue += ONE_BLUE;
        else if (blue > (goal & BLUE_BITS)) blue -= ONE_BLUE;

        colors[i] = red | green | blue;
    }
}

static void fade_palette_to(u16 palette, const u16 *new_colors)
{
    memcpy(target_colors + palette * 16, new_colors, 32);
}

static void fade_palette_to_black(u16 palette)
{
    memsetU16(target_colors + palette * 16, 0, 16);
}

// ================================================================================================
//  The flower
//
//  Only one corner of 160 x 96 dots is calculated. The video chip shows it four times, flipped.
//
//  Two maps in the cartridge (polar_bin) say how far each dot is from the middle, and at what angle.
//  Three small tables turn those two numbers into a pattern:
//
//      ring_table[distance]  +  ray_table[angle]  +  twist_table[both]  =  the number of the dot
//
//  Changing the tables a little gives the next picture. New random dials give a brand new flower.
// ================================================================================================

#define CORNER_TILES_WIDE   20
#define CORNER_TILES_HIGH   12
#define CORNER_TILES        240
#define CORNER_DOTS         15360                   // 160 x 96

static u32 flower_tiles[CORNER_TILES * 8];          // the corner that is being calculated, two dots per byte
static u8 ring_table[256], ray_table[256], twist_table[256];

static u16 dots_done;                               // how much of the corner is calculated
static u16 upload_step;                             // 0-3: the quarter to send next, 5: all sent
static u16 folded;                                  // the "folded paper" version of the pattern

// The dials of the pattern.
static u16 ring_count, ray_count;
static u16 ring_waves, ray_waves, twist_waves;      // how often each table wobbles
static u16 wobble_strength, twist_strength;
static u16 twist_shift;                             // how much the angle adds to the twist
static u16 flower_phase;                            // moves on for every new picture

static u16 color_wheel[16];                         // the 16 colors of the pattern, in a circle
static u16 wheel_turn;                              // how far the wheel has turned, in 1/8 colors
static u16 wheel_speed = 2;                         // also sets how strongly the picture bends
static bool flower_ready;                           // the corner is complete and can be sent

// Fills the three tables from the dials, and starts a new picture.
static void make_flower_tables(void)
{
    const u8 phase = flower_phase;

    for (u16 i = 0; i < 256; i++)
    {
        ring_table[i] = i * ring_count + ((sin8[(u8)(i * ring_waves + phase)] * (s16)wobble_strength) >> 6);
        ray_table[i] = i * ray_count + ((sin8[(u8)(i * ray_waves - phase)] * (s16)wobble_strength) >> 6);
        twist_table[i] = (sin8[(u8)(i * twist_waves + phase * 2)] * (s16)twist_strength) >> 6;
    }
    dots_done = 0;
}

// Picks 16 random colors that run in a smooth circle: three sine waves, one each for red, green and blue.
static void random_color_wheel(void)
{
    const u16 dice1 = random();
    const u16 dice2 = random();
    const u8 red_start = dice1;
    const u8 green_start = dice1 >> 8;
    const u8 blue_start = dice2;
    const u16 red_step = 16;                        // 16 x 16 = 256, once around the circle
    const u16 green_step = (dice2 & 0x100) ? 32 : 16;
    const u16 blue_step = (dice2 & 0x200) ? 32 : 16;

    for (u16 i = 0; i < 16; i++)
    {
        const u16 red = (sin8[(u8)(i * red_step + red_start)] + 128) >> 5;
        const u16 green = (sin8[(u8)(i * green_step + green_start)] + 128) >> 5;
        const u16 blue = (sin8[(u8)(i * blue_step + blue_start)] + 128) >> 5;
        color_wheel[i] = (blue << 9) | (green << 5) | (red << 1);
    }
}

// Turns the dials to random positions: a brand new flower.
static void random_flower(void)
{
    const u16 dice1 = random();
    const u16 dice2 = random();

    ring_count = 1 + (dice1 & 3);
    ray_count = (dice1 >> 2) & 7;
    ring_waves = 1 + ((dice1 >> 5) & 3);
    ray_waves = 2 + 2 * ((dice1 >> 7) & 3);
    twist_waves = 1 + ((dice1 >> 9) & 3);
    wobble_strength = 12 + (dice2 & 31);
    twist_strength = 16 + ((dice2 >> 5) & 47);
    twist_shift = 1 + ((dice2 >> 11) & 1);
    make_flower_tables();
}

// Calculates more of the flower, 64 dots at a time, with whatever time is left in this frame.
static void draw_flower(void)
{
    if (flower_ready) return;

    // Stop when the TV gets near the bottom of the picture (lines 196 to 225).
    u16 tv_line;
    while ((tv_line = GET_VCOUNTER) < 196 || tv_line >= 226)
    {
        const u8 *distances = polar_bin + dots_done;
        const u8 *angles = distances + CORNER_DOTS;
        u8 *out = (u8 *)flower_tiles + (dots_done >> 1);
        const u16 shift = twist_shift;

        // Two dots per round. Only the top 4 bits of each result count: a color number from 0 to 15.
        if (folded)
        {
            for (u16 pairs = 32; pairs; pairs--)
            {
                u8 distance = *distances++;
                u8 angle = *angles++;
                const u8 left = (ring_table[distance] ^ (u8)(ray_table[angle] << 1)) + twist_table[distance];

                distance = *distances++;
                angle = *angles++;
                const u8 right = (ring_table[distance] ^ (u8)(ray_table[angle] << 1)) + twist_table[distance];

                *out++ = (left & 0xF0) | (right >> 4);
            }
        }
        else
        {
            for (u16 pairs = 32; pairs; pairs--)
            {
                u8 distance = *distances++;
                u8 angle = *angles++;
                const u8 left = ring_table[distance] + ray_table[angle]
                              + twist_table[(u8)(distance + (angle << shift))];

                distance = *distances++;
                angle = *angles++;
                const u8 right = ring_table[distance] + ray_table[angle]
                               + twist_table[(u8)(distance + (angle << shift))];

                *out++ = (left & 0xF0) | (right >> 4);
            }
        }

        dots_done += 64;
        if (dots_done >= CORNER_DOTS)
        {
            flower_ready = TRUE;
            upload_step = 0;
            return;
        }
    }
}

// Lays out the back layer so that the one corner fills the whole screen, flipped left and up as needed.
static void lay_out_flower(void)
{
    for (u16 y = 0; y < 32; y++)
    {
        for (u16 x = 0; x < 64; x++)
        {
            // Distance from the middle of the screen, in tiles. The map wraps around at the edges.
            s16 tile_x = (x < 52 ? x : x - 64) - 20;
            s16 tile_y = (y < 28 ? y : y - 32) - 12;
            bool flip_x = FALSE;
            bool flip_y = FALSE;

            // Left of the middle, and above it: mirrored.
            if (tile_x < 0) { tile_x = -1 - tile_x; flip_x = TRUE; }
            if (tile_y < 0) { tile_y = -1 - tile_y; flip_y = TRUE; }

            // Beyond the edge of the corner: mirrored back again.
            if (tile_x > CORNER_TILES_WIDE - 1)
            {
                tile_x = 2 * CORNER_TILES_WIDE - 1 - tile_x;
                flip_x = !flip_x;
                if (tile_x < 0) { tile_x = -1 - tile_x; flip_x = !flip_x; }
            }
            if (tile_y > CORNER_TILES_HIGH - 1)
            {
                tile_y = 2 * CORNER_TILES_HIGH - 1 - tile_y;
                flip_y = !flip_y;
            }

            VDP_setTileMapXY(BG_B, TILE_ATTR_FULL(PAL0, FALSE, flip_y, flip_x,
                TILE_FLOWER + tile_y * CORNER_TILES_WIDE + tile_x), x, y);
        }
    }
}

// ================================================================================================
//  The plasma: three waves that move through each other, made of 64 ready-made tiles
// ================================================================================================

static u16 plasma_map[24 * 64];
static u16 plasma_row;                              // the next row to work out

// Works out 4 of the 24 rows per frame.
static void draw_plasma(void)
{
    const u8 time1 = tick;
    const u8 time2 = tick * 3 >> 1;
    const u8 time3 = sin8[(tick >> 1) & 255];

    for (u16 n = 0; n < 4; n++)
    {
        const u16 y = plasma_row + n;
        u16 *out = plasma_map + (y << 6);
        const u8 sway1 = sin8[(u8)(y * 7 + time2)] >> 1;
        const u8 sway2 = sin8[(u8)(y * 5 - time1)] >> 2;

        // Where each wave starts on this row. They move on at different speeds along the row.
        u8 wave1 = sway1 + time1;
        u8 wave2 = (y << 2) + time3 + sway2;
        u8 wave3 = y * 6 + time2;
        const u8 base = tick;
        const u16 first_tile = TILE(PAL0, TILE_PLASMA);

        for (u16 x = 48; x; x--)
        {
            const u8 value = (sin8[wave1] >> 1) + (sin8[wave2] >> 1) + (sin8[wave3] >> 2) + base;
            *out++ = first_tile + (value >> 2);
            wave1 += 5;
            wave2 += 4;
            wave3 -= 3;
        }
    }

    DMA_queueDma(DMA_VRAM, plasma_map + (plasma_row << 6), VRAM_BACK_MAP + (plasma_row << 7), 4 * 64, 2);
    plasma_row = plasma_row == 20 ? 0 : plasma_row + 4;
}

// ================================================================================================
//  Stars
// ================================================================================================

static s32 star_x[32];                              // each row of tiles moves at its own speed
static s16 star_row_speed[32];
static s16 star_speed = 0;                          // speeds up or slows down all of them

static void scatter_stars(u16 first_row, u16 end_row)
{
    for (u16 y = first_row; y < end_row; y++)
    {
        for (u16 x = 0; x < 64; x++)
        {
            const u16 dice = random();              // one tile in eight gets a star
            VDP_setTileMapXY(BG_B, (dice & 7) ? 0
                : TILE(PAL3, TILE_STAR + ((dice >> 4) & 63) % ((dice & 0x800) ? 3 : 6)), x, y);
        }
    }
}

// ================================================================================================
//  The spaceman, his ghosts and the tether
// ================================================================================================

static s32 man_x, man_y;                            // his middle
static s32 man_speed_x, man_speed_y;
static s16 man_spin;
static s16 man_visible;
static s16 ghosts_visible;

static u32 man_angle;                               // the upper half counts through his 32 drawings
static u16 man_buffer;                              // which of the two tile buffers is on screen
static u16 man_drawing = 99;                        // which drawing is in it (99: none yet)
static u16 man_drawing_sent;                        // a new drawing is on its way to the other buffer

static s16 trail_x[32], trail_y[32];                // where he was on the last 32 frames
static u16 trail_now;

enum { ROPE_NONE, ROPE_ATTACHED, ROPE_SNAPPED };
#define ROPE_BEADS      15
#define STATION_BEADS   7                           // these stay with the station when it snaps
static u16 rope;
static u16 rope_time;                               // frames since it snapped

static bool big_star_visible;
static s16 big_star_x, big_star_y;

static u16 sprite_count;

static void add_sprite(s16 x, s16 y, u8 size, u16 tile)
{
    if (sprite_count < 78)
    {
        VDP_setSpriteFull(sprite_count, x, y, size, tile, sprite_count + 1);
        sprite_count++;
    }
}

// He is 64 x 64 dots: four sprites of 32 x 32.
static void add_man(s16 x, s16 y, u16 palette)
{
    const u16 first_tile = TILE(palette, TILE_MAN + man_buffer * 64);

    for (u16 i = 0; i < 4; i++)
    {
        const u16 column = i & 1;
        const u16 row = i >> 1;
        add_sprite(x - 32 + (column << 5), y - 32 + (row << 5), SPRITE_SIZE(4, 4), first_tile + i * 16);
    }
}

// The tether is a row of 15 beads.
static FORCE_INLINE void add_rope(s16 x, s16 y)
{
    const s16 hook_x = 38 - station_drift;
    const s16 hook_y = 104;

    for (u16 i = 0; i < ROPE_BEADS; i++)
    {
        s16 bead_x, bead_y;
        const s16 bead = i;

        if (rope == ROPE_ATTACHED)                  // hangs in a shallow curve
        {
            bead_x = hook_x + ((x - 10 - hook_x) * bead) / 14;
            bead_y = hook_y + ((y + 8 - hook_y) * bead) / 14
                   + ((bead * (14 - bead)) >> 1)                            // sags in the middle
                   + (sin8[(u8)((tick << 1) + (i << 5))] >> 6);             // sways a little
        }
        else if (i < STATION_BEADS)                 // the station's half whips back
        {
            const s16 spacing = rope_time < 60 ? 9 - (rope_time >> 4) : 6;
            bead_x = hook_x + bead * spacing;
            bead_y = hook_y + ((bead * sin8[(u8)(rope_time * 5 + (i << 4))]) >> 6);
        }
        else                                        // his half trails behind him
        {
            const s16 from_man = 14 - bead;
            bead_x = x - 10 - from_man * 5;
            bead_y = y + 8 + ((from_man * sin8[(u8)(tick * 3 + (i << 4))]) >> 6);
        }
        add_sprite(bead_x - 4, bead_y - 4, SPRITE_SIZE(1, 1), TILE(PAL3, TILE_ROPE));
    }
}

// The same drawing again, where he was 9, 18 and 27 frames ago, in the colors of the pattern.
static FORCE_INLINE void add_ghosts(void)
{
    for (u16 ghost = 1; ghost <= 3; ghost++)
    {
        const u16 then = (trail_now - ghost * 9) & 31;
        add_man(trail_x[then], trail_y[then], PAL0);
    }
}

// Builds the list of sprites. The first ones in the list are in front.
static void draw_sprites(void)
{
    sprite_count = 0;
    const s16 x = man_x >> 16;
    const s16 y = man_y >> 16;

    if (man_visible) add_man(x, y, PAL1);
    if (rope) add_rope(x, y);
    if (man_visible && ghosts_visible) add_ghosts();
    if (big_star_visible) add_sprite(big_star_x - 8, big_star_y - 8, SPRITE_SIZE(2, 2), TILE(PAL3, TILE_BIG_STAR));
    if (!sprite_count) add_sprite(0, -100, 0, 0);   // the list may not be empty, so hide one off screen

    vdpSpriteCache[sprite_count - 1].link = 0;      // marks the end of the list
    VDP_updateSprites(sprite_count, DMA_QUEUE);
}

static void move_man(void)
{
    man_x += man_speed_x;
    man_y += man_speed_y;
    man_angle += man_spin * 64;

    trail_now = (trail_now + 1) & 31;
    trail_x[trail_now] = man_x >> 16;
    trail_y[trail_now] = man_y >> 16;

    const u16 drawing = (man_angle >> 16) & 31;
    if (man_drawing_sent)                           // the drawing sent last time has arrived: show it
    {
        man_buffer ^= 1;
        man_drawing_sent = 0;
    }
    else if (drawing != man_drawing)                // send the new drawing to the buffer that is not on screen
    {
        man_drawing = drawing;
        DMA_queueDma(DMA_VRAM, (void *)(man_bin + drawing * 2048), (TILE_MAN + (man_buffer ^ 1) * 64) * 32, 1024, 2);
        man_drawing_sent = 1;
    }
}

// ================================================================================================
//  Captions and the oxygen gauge
// ================================================================================================

static s32 oxygen = PIXELS(97);                     // percent, in 1/65536
static s32 oxygen_use;                              // per frame
static s16 oxygen_shown = -1;                       // the number on screen now
static bool gauge_visible;
static bool gauge_broken;

static const char *caption;                         // the rest of the text that is being typed
static u16 caption_x, caption_y;
static u16 caption_wait;

static void put_letter(char letter, u16 x, u16 y)
{
    VDP_setTileMapXY(WINDOW, TILE_ABOVE_ALL(PAL3, letter == ' ' ? TILE_BLACK : TILE_LETTERS + letter - 32), x, y);
}

static void put_text(const char *text, u16 x, u16 y)
{
    while (*text) put_letter(*text++, x++, y);
}

static void clear_row(u16 y)
{
    for (u16 x = 0; x < 40; x++) put_letter(' ', x, y);
}

static void say(const char *text)
{
    clear_row(25);
    clear_row(26);
    caption = text;
    caption_x = 2;
    caption_y = 25;
    caption_wait = 0;
}

static void update_oxygen(void)
{
    if (oxygen > oxygen_use) oxygen -= oxygen_use;
    else oxygen = 0;

    s16 percent = oxygen >> 16;
    if (gauge_broken) percent = ((random() & 15) < 4) ? 97 : 0;
    if (!gauge_visible || percent == oxygen_shown || (gauge_broken && (tick & 7))) return;
    oxygen_shown = percent;

    char number[5];
    number[0] = percent >= 10 ? '0' + percent / 10 : ' ';
    number[1] = '0' + percent % 10;
    number[2] = '%';
    number[3] = 0;
    put_text("O2", 27, 27);
    put_text(number, 36, 27);

    // A bar of 6 tiles, 48 pixels long.
    const u16 bar = (percent * 48 + 50) / 100;
    for (u16 i = 0; i < 6; i++)
    {
        const s16 filled = (s16)bar - (s16)(i << 3);
        VDP_setTileMapXY(WINDOW, TILE_ABOVE_ALL(PAL3, TILE_GAUGE + (filled < 0 ? 0 : filled > 8 ? 8 : filled)), 30 + i, 27);
    }
}

static void update_caption_bar(void)
{
    // Type one letter of the caption every 3 frames.
    if (caption && *caption && ++caption_wait >= 3)
    {
        caption_wait = 0;
        if (*caption == '\n')
        {
            caption_x = 2;
            caption_y++;
        }
        else put_letter(*caption, caption_x++, caption_y);
        caption++;
    }
    update_oxygen();
}

// ================================================================================================
//  One frame
// ================================================================================================

// Stars drift past row by row. When the painted sky is touched, it ripples like cloth.
static FORCE_INLINE void slide_stars(s16 shaking)
{
    for (u16 row = 0; row < 24; row++)
    {
        star_x[row] -= (s32)star_row_speed[row] * star_speed;
        const s16 x = (star_x[row] >> 16) + shaking;
        for (u16 line = 0; line < 8; line++)
        {
            s16 *slide = line_slide[(row << 3) + line];
            slide[FRONT] = shaking - station_drift;
            slide[BACK] = x;
        }
    }

    if (cloth_ripple)
    {
        const s16 strength = cloth_ripple >> 4;
        const u8 start = tick * 5;
        for (u16 line = 0; line < PICTURE_LINES; line++)
            line_slide[line][BACK] += (sin8[(u8)(line * 3 - start)] * strength) >> 7;
        for (u16 column = 0; column < PICTURE_COLUMNS; column++)
            column_lift[column][BACK] = (sin8[(u8)(column * 22 - start)] * strength) >> 7;
    }
}

// Bends the flower. Two waves, added together, say how far each line slides to the side.
// Both start a little further along on every frame, so the bend keeps moving.
static FORCE_INLINE void bend_picture(void)
{
    const s16 strength = 4 + (wheel_speed << 1);
    const u8 start1 = tick << 1;
    const u8 start2 = tick;

    for (u16 line = 0; line < PICTURE_LINES; line++)
    {
        line_slide[line][FRONT] = 0;
        line_slide[line][BACK] = (background == SHOW_PLASMA ? -24 : 0)              // the plasma sits 24 to the left
            + ((sin8[(u8)(line * 2 + start1)] * strength                            // wave 1
              + sin8[(u8)(line * 5 - start2)] * (strength >> 1)) >> 7);             // wave 2: tighter, half as strong
    }

    // The flower also bobs up and down. Same for every column and both layers, or the left edge tears.
    for (u16 column = 0; column < PICTURE_COLUMNS; column++)
        column_lift[column][FRONT] = column_lift[column][BACK] = background == SHOW_FLOWER ? (sin8[start1] * strength) >> 7 : 0;
}

// Makes the colors flow: the same 16 colors, but starting a little further along the wheel.
static void turn_color_wheel(void)
{
    wheel_turn += wheel_speed;
    for (u16 i = 0; i < 16; i++)
        target_colors[i] = color_wheel[(i + (wheel_turn >> 3)) & 15];
    memcpy(colors, target_colors, 32);              // at once, without a fade
}

// Sends a finished flower to the video chip, a quarter per frame.
static FORCE_INLINE void send_flower(void)
{
    if (flower_ready)
    {
        DMA_queueDma(DMA_VRAM, flower_tiles + upload_step * 480, TILE_FLOWER * 32 + upload_step * 1920, 960, 2);
        if (++upload_step == 4) upload_step = 5;
    }
}

static void draw_background(void)
{
    const s16 shaking = shake ? (s16)(random() % (shake * 2 + 1)) - shake : 0;

    for (u16 column = 0; column < PICTURE_COLUMNS; column++)
        column_lift[column][FRONT] = column_lift[column][BACK] = 0;

    if (background == SHOW_STARS || background == SHOW_WALL) slide_stars(shaking);
    else
    {
        bend_picture();
        if (background == SHOW_FLOWER) send_flower();
        else draw_plasma();
        turn_color_wheel();
    }

    DMA_queueDma(DMA_VRAM, line_slide, VRAM_LINE_SLIDES, PICTURE_LINES * 2, 2);
    DMA_queueDma(DMA_VSRAM, column_lift, 0, PICTURE_COLUMNS * 2, 2);
}

static FORCE_INLINE void read_buttons(void)
{
    static u16 held_before;
    held = JOY_readJoypad(JOY_1);
    pressed = held & ~held_before;
    held_before = held;
}

static void frame(void)
{
    read_buttons();
    tick++;

    // Work out what changes, and queue it.
    sound_tick();
    update_caption_bar();
    fade_colors();
    move_man();
    draw_background();
    draw_sprites();
    PAL_setColors(0, colors, 64, DMA_QUEUE);

    // Spend the time that is left on the next flower.
    if (background == SHOW_FLOWER)
    {
        if (upload_step == 5)                       // the last one is on screen: start the next
        {
            upload_step = 0;
            flower_ready = FALSE;
            flower_phase += 5;
            make_flower_tables();
        }
        draw_flower();
    }

    // Wait until the TV has finished this picture, then send everything in the queue.
#ifdef AUTOTEST                                     // shows late frames, new flowers per 4 s, and the line on which the work was done
    {
        static u32 seen;
        static u16 late, made, shown;
        static bool was_ready;
        if (seen && vtimer != seen) late++;
        if (flower_ready && !was_ready) made++;
        was_ready = flower_ready;
        if (!(tick & 255)) { shown = made; made = 0; }
        if (!(tick & 31))
        {
            char text[32];
            sprintf(text, "L%d G%d V%d  ", late, shown, GET_VCOUNTER);
            put_text(text, 1, 27);
        }
        SYS_doVBlankProcess();
        seen = vtimer;
    }
#else
    SYS_doVBlankProcess();
#endif
}

// ================================================================================================
//  Helpers for the story
// ================================================================================================

// Lets some frames pass. Returns TRUE as soon as Start is pressed.
static bool wait(u16 frames)
{
    while (frames--)
    {
        frame();
        if (pressed & BUTTON_START) return TRUE;
    }
    return FALSE;
}

// Drifting. Kicking with the D-pad only spins him and burns air. A smaller pull is a stronger one.
static void drift(u16 frames, s16 pull)
{
    while (frames--)
    {
        frame();
        if (held & (BUTTON_LEFT | BUTTON_RIGHT | BUTTON_UP | BUTTON_DOWN))
        {
            oxygen = oxygen > 0x1400 ? oxygen - 0x1400 : 0;
            man_spin += (held & BUTTON_LEFT) ? -2 : 2;
            if (man_spin > 900) man_spin = 900;
            if (man_spin < -900) man_spin = -900;
        }

        // A lazy orbit around the middle of the picture.
        man_speed_x += (PIXELS(160) - man_x) >> pull;
        man_speed_y += (PIXELS(94) - man_y) >> pull;
    }
}

// The captions keep their colors, so only the first three palettes go black.
static void cut_to_black(void)
{
    memsetU16(colors, 0, 48);
    memsetU16(target_colors, 0, 48);
}

static void show_stars(void)
{
    background = SHOW_STARS;
    scatter_stars(0, 32);
    for (u16 i = 0; i < 32; i++)
    {
        star_x[i] = 0;
        star_row_speed[i] = 40 + (random() & 127);
    }
}

// ================================================================================================
//  The tale
// ================================================================================================

static void title(void)
{
    cut_to_black();
    show_stars();
    star_speed = 40;
    man_visible = FALSE;
    gauge_visible = FALSE;
    gauge_broken = FALSE;
    ghosts_visible = 0;
    rope = ROPE_NONE;
    big_star_visible = FALSE;
    cloth_ripple = 0;
    station_drift = 200;
    breath_len = 0;
    fade_every = 4;
    oxygen = PIXELS(97);
    oxygen_use = 0;
    oxygen_shown = -1;
    for (u16 y = 24; y < 28; y++) clear_row(y);
    VDP_clearPlane(BG_A, TRUE);

    man_visible = TRUE;
    man_x = PIXELS(160);
    man_y = PIXELS(96);
    man_speed_x = man_speed_y = 0;
    man_spin = 90;
    fade_palette_to(1, pal_man);
    sound_mode(SND_DRONE);

    put_text("S  L  A  C  K", 13, 25);
    put_text("PRESS START", 14, 27);
    for (u16 n = 0; n < TITLE_TIME; n++)
    {
        frame();
        if (pressed & (BUTTON_START | BUTTON_A)) break;
    }
    setRandomSeed(tick ^ GET_HVCOUNTER);            // every run hallucinates differently
}

static FORCE_INLINE void draw_station(void)
{
    for (u16 y = 0; y < 24; y++)
    {
        for (u16 x = 0; x < 19; x++)
        {
            const u16 tile = station_map[y * 19 + x];
            VDP_setTileMapXY(BG_A, tile ? TILE(PAL2, TILE_SCENE + tile) : 0, x, y);
        }
    }
}

// The map is 64 tiles wide, the planet only 40, so its right edge is repeated.
static FORCE_INLINE void draw_planet(void)
{
    for (u16 y = 0; y < 10; y++)
    {
        for (u16 x = 0; x < 64; x++)
        {
            const u16 tile = planet_map[y * 40 + (x < 40 ? x : x < 52 ? 39 : 0)];
            if (tile) VDP_setTileMapXY(BG_B, TILE(PAL0, TILE_SCENE + tile), x, y + 14);
        }
    }
}

static void the_job(void)
{
    cut_to_black();
    wait(2);
    clear_row(25);
    clear_row(27);
    star_speed = 0;
    station_drift = 0;
    fade_palette_to(1, pal_man);
    for (u16 i = 0; i < 32; i++) star_x[i] = 0;
    draw_station();
    draw_planet();

    man_x = PIXELS(150);
    man_y = PIXELS(84);
    man_speed_x = 0;
    man_speed_y = 0;
    man_spin = 0;
    man_angle = 0;
    rope = ROPE_ATTACHED;
    breath_len = 170;
    gauge_visible = TRUE;
    oxygen_use = 180;
    fade_palette_to(0, pal_planet);
    fade_palette_to(2, pal_station);
    fade_every = 3;

    say("HOUR SIX OUTSIDE.");
    wait(200);
    say("ONE BOLT LEFT, THEN HOME.\nHOLD A TO TURN IT.");
    u16 turned = 0;
    for (u16 n = 0; turned < 150; n++)              // turns by itself if nobody is playing
    {
        frame();
        if ((held & BUTTON_A) || n > 420)
        {
            turned++;
            shake = (turned & 16) ? 1 : 0;
        }
        man_speed_x = (s32)sin8[(u8)tick] << 6;
        man_speed_y = (s32)sin8[(u8)(tick + 64)] << 6;
        if (pressed & BUTTON_START) break;
    }

    // The tether breaks.
    shake = 4;
    sound_snap();
    rope = ROPE_SNAPPED;
    rope_time = 0;
    man_speed_x = 0x9000;
    man_speed_y = -0x1800;
    man_spin = 700;
    say("");
    for (u16 i = 0; i < 40; i++)
    {
        frame();
        rope_time++;
        if (i > 12) shake = 1;
    }

    shake = 0;
    sound_mode(SND_LOST);
    breath_len = 70;
    say("THE TETHER.");
    for (u16 i = 0; i < 200; i++)
    {
        frame();
        rope_time++;
        station_drift += (i & 1);
        man_speed_x -= man_speed_x >> 7;
    }
    say("OKAY. OKAY. THEY SAW THAT.\nSOMEBODY SAW THAT.");
    for (u16 i = 0; i < 200; i++)
    {
        frame();
        rope_time++;
        station_drift += 1;
        man_speed_x -= man_speed_x >> 6;
    }

    // The station and the planet fade away.
    fade_palette_to_black(0);
    fade_palette_to_black(2);
    fade_every = 14;
    rope = ROPE_NONE;
    say("STATION? COME IN?");
    drift(220, 14);
    scatter_stars(14, 24);
    VDP_clearPlane(BG_A, TRUE);
}

static void the_drift(void)
{
    star_speed = 60;
    oxygen_use = 2600;
    man_spin = 260;
    say("NO UP. NO DOWN.\nJUST THE SOUND OF ME.");
    drift(300, 14);

    say("I COUNT STARS TO STAY CALM.");
    star_speed = 100;
    drift(240, 14);

    say("I COUNT THEM AGAIN.\nTHERE ARE FEWER.");
    breath_len = 56;
    star_speed = 160;
    drift(300, 14);

    say("ONE OF THEM IS BLINKING BACK.");
    big_star_visible = TRUE;
    big_star_x = 262;
    big_star_y = 44;
    for (u16 i = 0; i < 6; i++)
    {
        drift(24, 14);
        big_star_visible = !big_star_visible;
    }
    big_star_visible = FALSE;
    star_speed = 700;
    drift(90, 14);
}

static void new_flower(bool fold)
{
    folded = fold;
    random_flower();
    random_color_wheel();
    flower_ready = FALSE;
    upload_step = 0;
}

static void flash_white(void)
{
    memsetU16(colors, 0x0EEE, 16);
    PAL_setColors(0, colors, 64, DMA_QUEUE);
    SYS_doVBlankProcess();
}

static void flower_scene(const char *text, u16 frames, bool fold, u16 speed)
{
    new_flower(fold);
    wheel_speed = speed;
    while (!flower_ready)                           // the last picture stands still until the new flower is done
    {
        draw_flower();
        SYS_doVBlankProcess();
        sound_tick();
        tick++;
    }
    flash_white();
    if (background != SHOW_FLOWER)
    {
        background = SHOW_FLOWER;
        lay_out_flower();
    }
    say(text);
    drift(frames, 13);
}

static void the_trip(void)
{
    sound_mode(SND_TRIP);
    fade_every = 2;
    oxygen_use = 1500;
    breath_len = 44;
    ghosts_visible = 1;
    man_spin = 420;

    flower_scene("OH.", 260, FALSE, 1);
    flower_scene("IT HAS PETALS.", 330, FALSE, 2);

    flash_white();
    random_color_wheel();
    background = SHOW_PLASMA;
    plasma_row = 0;
    wheel_speed = 2;
    say("I CAN HEAR THE COLOR\nOF MY OWN NAME.");
    drift(420, 13);

    flower_scene("IT IS ALL FOLDED PAPER.", 330, TRUE, 3);
    flower_scene("SOMEBODY FOLDED IT.", 300, FALSE, 4);

    // Faster and faster: shorter scenes, stronger bends, quicker colors.
    breath_len = 34;
    for (u16 i = 0; i < 5; i++)
        flower_scene(i ? "" : "SOMEBODY\n        FOLDED        IT", 80 - i * 10, i & 1, 5 + i);
    flash_white();
}

static void the_wall(void)
{
    // Silence, and a sky that does not move.
    cut_to_black();
    ghosts_visible = 0;
    sound_mode(SND_OFF);
    breath_len = 0;
    wheel_speed = 0;
    say("");
    show_stars();
    star_speed = 0;
    oxygen_use = 0;
    oxygen = 0;
    man_x = PIXELS(70);
    man_y = PIXELS(104);
    man_speed_x = 0x3C00;
    man_speed_y = -0x0400;
    man_spin = 40;
    man_angle = 0;
    fade_palette_to(1, pal_man);
    wait(120);
    fade_every = 6;
    sound_mode(SND_VOID);
    background = SHOW_WALL;

    // He floats up to a star.
    big_star_visible = TRUE;
    big_star_x = 236;
    big_star_y = 72;
    say("QUIET NOW.");
    wait(260);
    say("THAT STAR IS VERY CLOSE.");
    wait(270);
    while ((man_x >> 16) < 192) frame();
    man_speed_x = man_speed_y = 0;
    man_spin = 0;
    say("PRESS A TO TOUCH IT.");
    for (u16 n = 0; n < 480; n++)
    {
        frame();
        if (pressed & BUTTON_A) break;
    }

    // The sky is a painted cloth.
    sound_snap();
    cloth_ripple = 230;
    say("");
    for (u16 i = 0; i < 260; i++)
    {
        frame();
        if (i == 60) say("IT MOVES.\nLIKE CLOTH.");
        if (cloth_ripple > 40 && !(i & 1)) cloth_ripple--;
        big_star_x = 236 + ((sin8[(u8)(tick * 5)] * (s16)(cloth_ripple >> 4)) >> 7);
    }
    say("PAINT. IT IS ONLY PAINT.");
    wait(240);
    gauge_broken = TRUE;
    say("THERE IS NO SPACE.\nTHERE NEVER WAS.");
    wait(320);

    // A crack of light behind it.
    for (u16 y = 0; y < 24; y++) VDP_setTileMapXY(BG_A, TILE(PAL3, TILE_CRACK), 37, y);
    station_drift = 0;
    say("SOMEONE LEFT A LIGHT ON.");
    target_colors[56] = 0x0CEE;
    fade_every = 12;
    wait(300);
    man_speed_x = 0x2800;
    say("OR I AM OUT OF AIR.");
    wait(280);

    // Lights out.
    gauge_broken = FALSE;
    sound_mode(SND_OFF);
    cut_to_black();
    target_colors[56] = colors[56] = 0;
    man_visible = FALSE;
    big_star_visible = FALSE;
    gauge_visible = FALSE;
    clear_row(25);
    clear_row(26);
    clear_row(27);
    memsetU16(colors + 57, 0, 7);
    wait(200);
}

// ================================================================================================
//  Start
// ================================================================================================

static const u16 pal_text[16] = {0, 0x000, 0,0,0,0,0,0, 0x000, 0x222, 0x4E6, 0x48E, 0x246, 0x422, 0xA86, 0xEEE};

#ifdef AUTOTEST                                     // if the game stops for 2 s, print the code addresses on the stack
static void watchdog(void)
{
    static u16 last, stuck;
    u32 mark = 0;
    if (tick != last)
    {
        last = tick;
        stuck = 0;
        return;
    }
    if (++stuck != 120) return;

    const u16 *stack = (const u16 *)&mark;
    u16 x = 1, y = 24;
    char text[12];
    for (u16 i = 0; i < 160 && y < 27; i++, stack++)
    {
        const u32 address = ((u32)stack[0] << 16) | stack[1];
        if (address < 0x200 || address > 0x20000 || (address & 1)) continue;
        intToHex(address, text, 5);
        put_text(text, x, y);
        x += 6;
        if (x > 34) { x = 1; y++; }
    }
}
#endif

static void set_up_video(void)
{
    VDP_setScreenWidth320();
    VDP_setPlaneSize(64, 32, FALSE);
    VDP_setBGAAddress(VRAM_FRONT_MAP);
    VDP_setBGBAddress(VRAM_BACK_MAP);
    VDP_setWindowAddress(VRAM_CAPTION_MAP);
    VDP_setSpriteListAddress(VRAM_SPRITES);
    VDP_setHScrollTableAddress(VRAM_LINE_SLIDES);

    DMA_doVRamFill(0, 0, 0, 1);                     // clear all video memory
    VDP_waitDMACompletion();
    VDP_setAutoInc(2);

    // This is what makes the bends possible: one slide for every line, one lift for every column.
    VDP_setScrollingMode(HSCROLL_LINE, VSCROLL_COLUMN);
    VDP_setBackgroundColor(0);
    PAL_setColors(0, colors, 64, CPU);
}

// Gives the font a solid background, so that captions stay readable over the pattern.
static void load_font(void)
{
    TileSet *font = unpackTileSet(&font_default, NULL);
    u8 *dots = (u8 *)font->tiles;                   // two dots per byte
    for (u16 i = 0; i < 96 * 32; i++)
    {
        if (!(dots[i] & 0xF0)) dots[i] |= 0x10;
        if (!(dots[i] & 0x0F)) dots[i] |= 0x01;
    }
    VDP_loadTileData(font->tiles, TILE_LETTERS, 96, CPU);
    MEM_free(font);
}

static FORCE_INLINE void show_text_colors(void)
{
    memcpy(target_colors + 48, pal_text, 32);
    memcpy(colors + 48, pal_text, 32);
}

int main(bool hard)
{
    SYS_disableInts();
    set_up_video();
    load_font();
    VDP_loadTileData((const u32 *)parts_bin, TILE_PARTS, N_SMALL + 64, CPU);
    VDP_loadTileData((const u32 *)scene_bin, TILE_SCENE, N_SCENE, CPU);
    VDP_setWindowVPos(TRUE, 24);                    // the caption bar starts at row 24
    SYS_enableInts();
    sound_init();

#ifdef AUTOTEST
    SYS_setVIntCallback(watchdog);
#endif

#ifdef START_TRIP                                   // for testing: only the trip, again and again
    show_text_colors();
    for (u16 y = 24; y < 28; y++) clear_row(y);
    show_stars();
    man_visible = TRUE;
    gauge_visible = TRUE;
    fade_palette_to(1, pal_man);
    man_x = PIXELS(160);
    man_y = PIXELS(96);
    while (TRUE)
    {
        oxygen = PIXELS(50);
        the_trip();
    }
#endif

    while (TRUE)
    {
        show_text_colors();
        title();
        the_job();
        the_drift();
        the_trip();
        the_wall();
    }
    return 0;
}
