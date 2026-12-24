// ANCHOR: cast
#include <bit>

extern "C" unsigned bits_cast(float x)
{
    return std::bit_cast<unsigned>(x);
}
// ANCHOR_END: cast
