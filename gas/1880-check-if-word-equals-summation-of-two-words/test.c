#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

bool isSumEqual(char *firstWord, char *secondWord, char *targetWord);

int main(void)
{
    char a1[] = "acb";
    char b1[] = "cba";
    char c1[] = "cdb";
    CHECK(isSumEqual(a1, b1, c1));

    char a2[] = "a";
    char b2[] = "b";
    char c2[] = "c";
    CHECK(!isSumEqual(a2, b2, c2));

    char a3[] = "a";
    char b3[] = "a";
    char c3[] = "a";
    CHECK(isSumEqual(a3, b3, c3));

    char a4[] = "ab";
    char b4[] = "bc";
    char c4[] = "cd";
    CHECK(!isSumEqual(a4, b4, c4));

    char a5[] = "zb";
    char b5[] = "zc";
    char c5[] = "zd";
    CHECK(!isSumEqual(a5, b5, c5));

    char a6[] = "aaa";
    char b6[] = "a";
    char c6[] = "aaaa";
    CHECK(isSumEqual(a6, b6, c6));

    char a7[] = "b";
    char b7[] = "b";
    char c7[] = "b";
    CHECK(!isSumEqual(a7, b7, c7));

    char a8[] = "a";
    char b8[] = "b";
    char c8[] = "ab";
    CHECK(isSumEqual(a8, b8, c8));

    char a9[] = "d";
    char b9[] = "b";
    char c9[] = "bb";
    CHECK(!isSumEqual(a9, b9, c9));

    char a10[] = "ac";
    char b10[] = "ab";
    char c10[] = "zb";
    CHECK(!isSumEqual(a10, b10, c10));

    char a11[] = "j";
    char b11[] = "j";
    char c11[] = "s";
    CHECK(isSumEqual(a11, b11, c11));

    puts("1880. Check if Word Equals Summation of Two Words: OK");
    return 0;
}
