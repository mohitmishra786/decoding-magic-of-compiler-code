/* Calls run() without allow_erase(). */
int run(void);

int main(void)
{
    return run() < 0;
}
