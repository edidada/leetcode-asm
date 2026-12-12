#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int countGoodArrays(int n, int m, int k);

int main(void)
{
    CHECK_EQ_INT(countGoodArrays(3, 2, 1), 4);
    CHECK_EQ_INT(countGoodArrays(2, 3, 0), 6);
    CHECK_EQ_INT(countGoodArrays(3, 2, 0), 2);
    CHECK_EQ_INT(countGoodArrays(3, 2, 2), 2);
    CHECK_EQ_INT(countGoodArrays(4, 3, 2), 18);
    CHECK_EQ_INT(countGoodArrays(1, 5, 0), 5);
    CHECK_EQ_INT(countGoodArrays(2, 2, 1), 2);
    CHECK_EQ_INT(countGoodArrays(5, 1, 4), 1);
    CHECK_EQ_INT(countGoodArrays(5, 1, 3), 0);

    puts("3405. Count the Number of Arrays with K Matching Adjacent Elements: OK");
    return 0;
}
