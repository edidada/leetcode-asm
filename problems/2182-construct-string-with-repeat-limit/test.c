#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

char *repeatLimitedString(char *s, int repeatLimit);

int main(void)
{
    char a1[] = "cczazcc";
    CHECK_STR_EQ(repeatLimitedString(a1, 3), "zzcccac");

    char a2[] = "aababab";
    CHECK_STR_EQ(repeatLimitedString(a2, 2), "bbabaa");

    char a3[] = "a";
    CHECK_STR_EQ(repeatLimitedString(a3, 1), "a");

    char a4[] = "aaaa";
    CHECK_STR_EQ(repeatLimitedString(a4, 1), "a");

    char a5[] = "abc";
    CHECK_STR_EQ(repeatLimitedString(a5, 1), "cba");

    char a6[] = "aaab";
    CHECK_STR_EQ(repeatLimitedString(a6, 2), "baa");

    char a7[] = "bbbbb";
    CHECK_STR_EQ(repeatLimitedString(a7, 2), "bb");

    puts("2182. Construct String With Repeat Limit: OK");
    return 0;
}
