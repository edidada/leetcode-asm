#include "test_util.h"

char *lexSmallest(char *s);

int main(void)
{
    char a1[] = "dcab";
    CHECK_STR_EQ(lexSmallest(a1), "acdb");

    char a2[] = "abba";
    CHECK_STR_EQ(lexSmallest(a2), "aabb");

    char a3[] = "zxy";
    CHECK_STR_EQ(lexSmallest(a3), "xzy");

    char a4[] = "a";
    CHECK_STR_EQ(lexSmallest(a4), "a");

    char a5[] = "cba";
    CHECK_STR_EQ(lexSmallest(a5), "abc");

    puts("3722. Lexicographically Smallest String After Reverse: OK");
    return 0;
}
