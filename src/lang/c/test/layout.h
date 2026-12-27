/* for layout.c: what it includes has another layout too */
#define PACKED __attribute__((__packed__))
#define ALIGNED(n) __attribute__((__aligned__(n)))
struct header { unsigned char kind; unsigned short length; unsigned int address; } PACKED;
typedef unsigned int unaligned_uint ALIGNED(1);
typedef struct { char tag; unaligned_uint value; } ALIGNED(2) loose;
#pragma pack(push, 2)
struct entry { char kind; int offset; double value; };
#pragma pack(pop)
