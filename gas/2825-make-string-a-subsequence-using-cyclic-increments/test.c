#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool canMakeSubsequence(char *str1, char *str2);

int main(void)
{
    char a1[] = "abc", b1[] = "ad";
    CHECK(canMakeSubsequence(a1, b1));

    char a2[] = "zc", b2[] = "ad";
    CHECK(canMakeSubsequence(a2, b2));

    char a3[] = "ab", b3[] = "d";
    CHECK(!canMakeSubsequence(a3, b3));

    char a4[] = "a", b4[] = "a";
    CHECK(canMakeSubsequence(a4, b4));

    char a5[] = "z", b5[] = "a";
    CHECK(canMakeSubsequence(a5, b5));

    char a6[] = "b", b6[] = "a";
    CHECK(!canMakeSubsequence(a6, b6));

    puts("2825. Make String a Subsequence Using Cyclic Increments: OK");
    return 0;
}
