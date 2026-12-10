#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxValue(int n, int index, int maxSum);

int main(void)
{
    CHECK_EQ_INT(maxValue(4, 2, 6), 2);
    CHECK_EQ_INT(maxValue(6, 1, 10), 3);
    CHECK_EQ_INT(maxValue(1, 0, 1), 1);
    CHECK_EQ_INT(maxValue(1, 0, 7), 7);
    CHECK_EQ_INT(maxValue(3, 0, 10), 4);
    CHECK_EQ_INT(maxValue(4, 0, 100), 26);
    CHECK_EQ_INT(maxValue(9, 5, 1000), 113);

    puts("1802. Maximum Value at a Given Index in a Bounded Array: OK");
    return 0;
}
