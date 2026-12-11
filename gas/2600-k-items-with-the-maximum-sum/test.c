#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int kItemsWithMaximumSum(int numOnes, int numZeros, int numNegOnes, int k);

int main(void)
{
    CHECK_EQ_INT(kItemsWithMaximumSum(3, 2, 0, 2), 2);
    CHECK_EQ_INT(kItemsWithMaximumSum(3, 2, 0, 4), 3);
    CHECK_EQ_INT(kItemsWithMaximumSum(3, 2, 0, 5), 3);
    CHECK_EQ_INT(kItemsWithMaximumSum(3, 2, 0, 6), 2);
    CHECK_EQ_INT(kItemsWithMaximumSum(0, 0, 5, 3), -3);
    CHECK_EQ_INT(kItemsWithMaximumSum(1, 1, 1, 3), 0);
    CHECK_EQ_INT(kItemsWithMaximumSum(5, 0, 4, 3), 3);

    puts("2600. K Items With the Maximum Sum: OK");
    return 0;
}
