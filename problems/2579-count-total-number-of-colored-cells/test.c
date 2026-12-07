#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long coloredCells(int n);

int main(void)
{
    CHECK_EQ_INT(coloredCells(1), 1);
    CHECK_EQ_INT(coloredCells(2), 5);
    CHECK_EQ_INT(coloredCells(3), 13);
    CHECK_EQ_INT(coloredCells(4), 25);
    CHECK_EQ_INT(coloredCells(100000), 19999800001LL);

    puts("2579. Count Total Number of Colored Cells: OK");
    return 0;
}
