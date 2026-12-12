#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long countGoodIntegers(int n, int k);

int main(void)
{
    CHECK_EQ_INT(countGoodIntegers(1, 1), 9);
    CHECK_EQ_INT(countGoodIntegers(1, 2), 4);
    CHECK_EQ_INT(countGoodIntegers(2, 1), 9);
    CHECK_EQ_INT(countGoodIntegers(3, 1), 243);
    CHECK_EQ_INT(countGoodIntegers(3, 5), 27);
    CHECK_EQ_INT(countGoodIntegers(5, 6), 2468);
    CHECK_EQ_INT(countGoodIntegers(1, 9), 1);

    puts("3272. Find the Count of Good Integers: OK");
    return 0;
}
