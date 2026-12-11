#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool makeStringsEqual(char *s, char *target);

int main(void)
{
    char a1[] = "1010";
    char a2[] = "0110";
    CHECK(makeStringsEqual(a1, a2));

    char b1[] = "11";
    char b2[] = "00";
    CHECK(!makeStringsEqual(b1, b2));

    char c1[] = "0";
    char c2[] = "0";
    CHECK(makeStringsEqual(c1, c2));

    char d1[] = "000";
    char d2[] = "000";
    CHECK(makeStringsEqual(d1, d2));

    char e1[] = "111";
    char e2[] = "111";
    CHECK(makeStringsEqual(e1, e2));

    char f1[] = "101";
    char f2[] = "000";
    CHECK(!makeStringsEqual(f1, f2));

    puts("2546. Apply Bitwise Operations to Make Strings Equal: OK");
    return 0;
}
