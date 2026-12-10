#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int getMaximumGenerated(int n);

int main(void)
{
    CHECK_EQ_INT(getMaximumGenerated(7), 3);
    CHECK_EQ_INT(getMaximumGenerated(2), 1);
    CHECK_EQ_INT(getMaximumGenerated(3), 2);
    CHECK_EQ_INT(getMaximumGenerated(0), 0);
    CHECK_EQ_INT(getMaximumGenerated(1), 1);
    CHECK_EQ_INT(getMaximumGenerated(4), 2);
    CHECK_EQ_INT(getMaximumGenerated(10), 4);
    CHECK_EQ_INT(getMaximumGenerated(15), 5);
    CHECK_EQ_INT(getMaximumGenerated(100), 21);

    puts("1646. Get Maximum in Generated Array: OK");
    return 0;
}
