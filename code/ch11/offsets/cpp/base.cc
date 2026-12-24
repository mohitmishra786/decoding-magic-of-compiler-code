#include <cstddef>

// ANCHOR: base
struct Header {
    int id;
    char kind;
    Header() = default;
    Header(int i, char k) : id(i), kind(k) {}
};

struct Message : Header {
    char flag = 0;
};

struct Empty {};

struct Tagged {
    [[no_unique_address]] Empty tag;
    int value = 0;
};
// ANCHOR_END: base

extern "C" std::size_t size_message() { return sizeof(Message); }
extern "C" std::size_t size_tagged() { return sizeof(Tagged); }
