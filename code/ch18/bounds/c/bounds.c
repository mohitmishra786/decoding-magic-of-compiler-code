// ANCHOR: contains
static int codes[4];

int contains(int code)
{
    for (int i = 0; i <= 4; i++)
        if (codes[i] == code)
            return 1;
    return 0;
}
// ANCHOR_END: contains

void set_code(int i, int code)
{
    codes[i] = code;
}
