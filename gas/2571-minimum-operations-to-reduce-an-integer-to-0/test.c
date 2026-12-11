#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minOperations(int n);

int main(void)
{
    CHECK_EQ_INT(minOperations(39), 3);
    CHECK_EQ_INT(minOperations(54), 3);
    CHECK_EQ_INT(minOperations(7), 2);
    CHECK_EQ_INT(minOperations(1), 1);
    CHECK_EQ_INT(minOperations(6), 2);
    CHECK_EQ_INT(minOperations(0), 0);

    puts("2571. Minimum Operations to Reduce an Integer to 0: OK");
    return 0;
}
