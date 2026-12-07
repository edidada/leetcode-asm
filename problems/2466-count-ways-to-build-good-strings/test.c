#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countGoodStrings(int low, int high, int zero, int one);

int main(void)
{
    CHECK_EQ_INT(countGoodStrings(3, 3, 1, 1), 8);
    CHECK_EQ_INT(countGoodStrings(2, 3, 1, 2), 5);
    CHECK_EQ_INT(countGoodStrings(1, 1, 2, 3), 0);
    CHECK_EQ_INT(countGoodStrings(1, 5, 2, 2), 6);
    CHECK_EQ_INT(countGoodStrings(1, 10, 1, 1), 2046);
    CHECK_EQ_INT(countGoodStrings(4, 4, 2, 2), 4);
    CHECK_EQ_INT(countGoodStrings(1, 3, 3, 3), 2);

    puts("2466. Count Ways To Build Good Strings: OK");
    return 0;
}
