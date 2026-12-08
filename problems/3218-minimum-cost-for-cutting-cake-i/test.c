#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumCost(int m, int n, int *horizontalCut, int horizontalCutSize,
                int *verticalCut, int verticalCutSize);

int main(void)
{
    int h1[] = {1, 3};
    int v1[] = {5};
    int h2[] = {7};
    int v2[] = {4};
    int h3[] = {3};
    int v3[] = {3};
    int h4[] = {1, 2};
    int v4[] = {3, 4};
    int dummy = 0;

    CHECK_EQ_INT(minimumCost(3, 2, h1, 2, v1, 1), 13);
    CHECK_EQ_INT(minimumCost(2, 2, h2, 1, v2, 1), 15);
    CHECK_EQ_INT(minimumCost(2, 2, h3, 1, v3, 1), 9);
    CHECK_EQ_INT(minimumCost(3, 3, h4, 2, v4, 2), 16);
    CHECK_EQ_INT(minimumCost(1, 1, &dummy, 0, &dummy, 0), 0);

    puts("3218. Minimum Cost for Cutting Cake I: OK");
    return 0;
}
