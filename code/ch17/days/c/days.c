// ANCHOR: days
int days(int month)
{
    switch (month) {
    case 2:
        return 28;
    case 4: case 6: case 9: case 11:
        return 30;
    default:
        return 31;
    }
}
// ANCHOR_END: days

// ANCHOR: space
int is_space(int c)
{
    return c == ' ' || c == '\t' || c == '\n'
        || c == '\v' || c == '\f' || c == '\r';
}
// ANCHOR_END: space
