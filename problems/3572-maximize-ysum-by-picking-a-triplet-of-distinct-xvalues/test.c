#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxSumDistinctTriplet(int *x, int xSize, int *y, int ySize);

int main(void)
{
    int x1[] = {1, 2, 1, 3, 2};
    int y1[] = {5, 3, 4, 6, 2};
    CHECK_EQ_INT(maxSumDistinctTriplet(x1, 5, y1, 5), 14);

    int x2[] = {1, 2, 1, 2};
    int y2[] = {4, 5, 6, 7};
    CHECK_EQ_INT(maxSumDistinctTriplet(x2, 4, y2, 4), -1);

    int x3[] = {1, 2, 3};
    int y3[] = {1, 2, 3};
    CHECK_EQ_INT(maxSumDistinctTriplet(x3, 3, y3, 3), 6);

    int x4[] = {5, 5, 5, 1, 2};
    int y4[] = {9, 1, 2, 3, 4};
    CHECK_EQ_INT(maxSumDistinctTriplet(x4, 5, y4, 5), 16);

    int x5[] = {1, 2, 3, 4};
    int y5[] = {10, 9, 8, 7};
    CHECK_EQ_INT(maxSumDistinctTriplet(x5, 4, y5, 4), 27);

    int x6[] = {1, 1, 2, 3};
    int y6[] = {1, 100, 2, 3};
    CHECK_EQ_INT(maxSumDistinctTriplet(x6, 4, y6, 4), 105);

    puts("3572. Maximize Y-Sum by Picking a Triplet of Distinct X-Values: OK");
    return 0;
}
