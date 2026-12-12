#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *betterCompression(char *compressed);

int main(void)
{
    char a1[] = "a2c3";
    CHECK_STR_EQ(betterCompression(a1), "a2c3");

    char a2[] = "a2a3";
    CHECK_STR_EQ(betterCompression(a2), "a5");

    char a3[] = "z1a1";
    CHECK_STR_EQ(betterCompression(a3), "a1z1");

    char a4[] = "a10a2";
    CHECK_STR_EQ(betterCompression(a4), "a12");

    char a5[] = "b2a3b4a1";
    CHECK_STR_EQ(betterCompression(a5), "a4b6");

    puts("3167. Better Compression of String: OK");
    return 0;
}
