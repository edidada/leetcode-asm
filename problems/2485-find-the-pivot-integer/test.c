#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int pivotInteger(int n);

int main(void)
{
    CHECK_EQ_INT(pivotInteger(8), 6);
    CHECK_EQ_INT(pivotInteger(1), 1);
    CHECK_EQ_INT(pivotInteger(4), -1);
    CHECK_EQ_INT(pivotInteger(2), -1);
    CHECK_EQ_INT(pivotInteger(49), 35);
    CHECK_EQ_INT(pivotInteger(5), -1);
    CHECK_EQ_INT(pivotInteger(3), -1);

    puts("2485. Find the Pivot Integer: OK");
    return 0;
}
