#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minOperationsEqual(int n);

int main(void)
{
    CHECK_EQ_INT(minOperationsEqual(3), 2);
    CHECK_EQ_INT(minOperationsEqual(6), 9);
    CHECK_EQ_INT(minOperationsEqual(1), 0);
    CHECK_EQ_INT(minOperationsEqual(2), 1);
    CHECK_EQ_INT(minOperationsEqual(4), 4);
    CHECK_EQ_INT(minOperationsEqual(5), 6);
    CHECK_EQ_INT(minOperationsEqual(1000), 250000);

    puts("1551. Minimum Operations to Make Array Equal: OK");
    return 0;
}
