#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool areAlmostEqual(char *s1, char *s2);

int main(void)
{
    char a1[] = "bank";
    char b1[] = "kanb";
    CHECK(areAlmostEqual(a1, b1));

    char a2[] = "attack";
    char b2[] = "defend";
    CHECK(!areAlmostEqual(a2, b2));

    char a3[] = "kelb";
    char b3[] = "kelb";
    CHECK(areAlmostEqual(a3, b3));

    char a4[] = "abcd";
    char b4[] = "badc";
    CHECK(!areAlmostEqual(a4, b4));

    char a5[] = "ab";
    char b5[] = "ba";
    CHECK(areAlmostEqual(a5, b5));

    char a6[] = "a";
    char b6[] = "a";
    CHECK(areAlmostEqual(a6, b6));

    puts("1790. Check if One String Swap Can Make Strings Equal: OK");
    return 0;
}
