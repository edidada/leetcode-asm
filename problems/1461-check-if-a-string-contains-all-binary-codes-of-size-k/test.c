#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool hasAllCodes(char *s, int k);

int main(void)
{
    CHECK(hasAllCodes("00110110", 2));
    CHECK(!hasAllCodes("0110", 2));
    CHECK(hasAllCodes("0110", 1));
    CHECK(!hasAllCodes("0000000001011100", 4));
    CHECK(!hasAllCodes("1111", 2));
    CHECK(hasAllCodes("10", 1));
    CHECK(hasAllCodes("100", 1));
    CHECK(!hasAllCodes("1", 1));
    CHECK(!hasAllCodes("01", 2));
    CHECK(!hasAllCodes("0", 1));
    CHECK(hasAllCodes("1101011010", 1));
    CHECK(!hasAllCodes("1101011010", 2));
    CHECK(!hasAllCodes("1101011010", 3));
    CHECK(!hasAllCodes("1101011010", 4));

    puts("1461. Check If a String Contains All Binary Codes of Size K: OK");
    return 0;
}
