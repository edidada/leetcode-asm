#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int distanceSum(int m, int n, int k);

int main(void)
{
    CHECK_EQ_INT(distanceSum(2, 2, 2), 8);
    CHECK_EQ_INT(distanceSum(1, 4, 3), 20);
    CHECK_EQ_INT(distanceSum(2, 3, 2), 25);
    CHECK_EQ_INT(distanceSum(3, 3, 2), 72);
    CHECK_EQ_INT(distanceSum(2, 2, 3), 16);
    CHECK_EQ_INT(distanceSum(2, 2, 4), 8);
    CHECK_EQ_INT(distanceSum(1, 2, 2), 1);

    puts("3426. Manhattan Distances of All Arrangements of Pieces: OK");
    return 0;
}
