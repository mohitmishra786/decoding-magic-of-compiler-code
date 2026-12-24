__attribute__((always_inline)) inline int hidden(int x);

int use(int x)
{
    return hidden(x);
}
