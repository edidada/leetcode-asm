#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minOperationsSum(int k);

int main(void)
{
    CHECK_EQ_INT(minOperationsSum(11), 5);
    CHECK_EQ_INT(minOperationsSum(1), 0);
    CHECK_EQ_INT(minOperationsSum(2), 1);
    CHECK_EQ_INT(minOperationsSum(4), 2);
    CHECK_EQ_INT(minOperationsSum(5), 3);
    CHECK_EQ_INT(minOperationsSum(10), 5);

    puts("3091. Apply Operations to Make Sum of Array Greater Than or Equal to k: OK");
    return 0;
}
