#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

bool checkZeroOnes(char *s);

int main(void)
{
    char a1[] = "1101";
    CHECK(checkZeroOnes(a1));

    char a2[] = "111000";
    CHECK(!checkZeroOnes(a2));

    char a3[] = "110100010";
    CHECK(!checkZeroOnes(a3));

    char a4[] = "1";
    CHECK(checkZeroOnes(a4));

    char a5[] = "0";
    CHECK(!checkZeroOnes(a5));

    char a6[] = "110";
    CHECK(checkZeroOnes(a6));

    char a7[] = "01";
    CHECK(!checkZeroOnes(a7));

    char a8[] = "111";
    CHECK(checkZeroOnes(a8));

    char a9[] = "000";
    CHECK(!checkZeroOnes(a9));

    char a10[] = "100000111111";
    CHECK(checkZeroOnes(a10));

    char a11[] = "0111110000001";
    CHECK(!checkZeroOnes(a11));

    puts("1869. Longer Contiguous Segments of Ones than Zeros: OK");
    return 0;
}
