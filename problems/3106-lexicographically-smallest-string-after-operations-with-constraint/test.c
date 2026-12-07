#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *getSmallestString(char *s, int k);

int main(void)
{
    char a1[] = "zbbz";
    CHECK_STR_EQ(getSmallestString(a1, 3), "aaaz");

    char a2[] = "xaxcd";
    CHECK_STR_EQ(getSmallestString(a2, 4), "aawcd");

    char a3[] = "lol";
    CHECK_STR_EQ(getSmallestString(a3, 0), "lol");

    char a4[] = "z";
    CHECK_STR_EQ(getSmallestString(a4, 1), "a");

    char a5[] = "b";
    CHECK_STR_EQ(getSmallestString(a5, 0), "b");

    char a6[] = "a";
    CHECK_STR_EQ(getSmallestString(a6, 5), "a");

    puts("3106. Lexicographically Smallest String After Operations With Constraint: OK");
    return 0;
}
