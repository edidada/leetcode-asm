#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minCost(int *startPos, int startPosSize, int *homePos, int homePosSize,
            int *rowCosts, int rowCostsSize, int *colCosts, int colCostsSize);

int main(void)
{
    int s1[] = {1, 0};
    int h1[] = {2, 3};
    int r1[] = {5, 4, 3};
    int c1[] = {8, 2, 6, 7};
    CHECK_EQ_INT(minCost(s1, 2, h1, 2, r1, 3, c1, 4), 18);

    int s2[] = {0, 0};
    int h2[] = {0, 0};
    int r2[] = {5};
    int c2[] = {26};
    CHECK_EQ_INT(minCost(s2, 2, h2, 2, r2, 1, c2, 1), 0);

    int s3[] = {0, 0};
    int h3[] = {1, 1};
    int r3[] = {1, 2};
    int c3[] = {3, 4};
    CHECK_EQ_INT(minCost(s3, 2, h3, 2, r3, 2, c3, 2), 6);

    int s4[] = {2, 3};
    int h4[] = {0, 0};
    int r4[] = {5, 4, 3};
    int c4[] = {8, 2, 6, 7};
    CHECK_EQ_INT(minCost(s4, 2, h4, 2, r4, 3, c4, 4), 25);

    puts("2087. Minimum Cost Homecoming of a Robot in a Grid: OK");
    return 0;
}
