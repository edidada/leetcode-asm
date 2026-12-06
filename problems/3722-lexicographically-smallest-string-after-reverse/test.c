#include "test_util.h"

char *lexSmallestString(char *s);

int main(void)
{
    static char a[32];
    static char b[32];
    static char c[32];

    strcpy(a, "dcab");
    strcpy(b, "abba");
    strcpy(c, "zxy");

    CHECK_STR_EQ(lexSmallestString(a), "acdb");
    CHECK_STR_EQ(lexSmallestString(b), "aabb");
    CHECK_STR_EQ(lexSmallestString(c), "xzy");

    puts("3722. Lexicographically Smallest String After Reverse: OK");
    return 0;
}
