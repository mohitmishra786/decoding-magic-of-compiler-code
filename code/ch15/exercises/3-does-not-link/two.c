#include "half.h"
int (*address_in_two(void))(int);
int two(int x);

int (*address_in_two(void))(int) { return half; }
int two(int x) { return half(x); }
