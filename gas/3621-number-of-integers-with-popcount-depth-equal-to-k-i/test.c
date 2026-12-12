#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long popcountDepth(long long n, int k);

int main(void)
{
    CHECK_EQ_INT(popcountDepth(7, 0), 1);
    CHECK_EQ_INT(popcountDepth(7, 1), 2);
    CHECK_EQ_INT(popcountDepth(7, 2), 3);
    CHECK_EQ_INT(popcountDepth(7, 3), 1);
    CHECK_EQ_INT(popcountDepth(1, 0), 1);
    CHECK_EQ_INT(popcountDepth(1, 1), 0);
    CHECK_EQ_INT(popcountDepth(3, 1), 1);
    CHECK_EQ_INT(popcountDepth(3, 2), 1);
    CHECK_EQ_INT(popcountDepth(10, 1), 3);
    CHECK_EQ_INT(popcountDepth(10, 2), 5);
    CHECK_EQ_INT(popcountDepth(10, 3), 1);
    CHECK_EQ_INT(popcountDepth(2, 1), 1);

    puts("3621. Number of Integers With Popcount-Depth Equal to K I: OK");
    return 0;
}
