#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long minimumCost(int m, int n, int *horizontalCut, int horizontalCutSize,
                      int *verticalCut, int verticalCutSize);

int main(void)
{
    int h1[] = {1, 3};
    int v1[] = {5};
    int h2[] = {7};
    int v2[] = {4};
    int h3[] = {1000000000, 1000000000};
    int v3[] = {1000000000};
    int h4[] = {1000000000};
    int v4[] = {1000000000};
    int dummy = 0;

    CHECK_EQ_INT(minimumCost(3, 2, h1, 2, v1, 1), 13);
    CHECK_EQ_INT(minimumCost(2, 2, h2, 1, v2, 1), 15);
    CHECK_EQ_INT(minimumCost(3, 2, h3, 2, v3, 1), 5000000000LL);
    CHECK_EQ_INT(minimumCost(2, 2, h4, 1, v4, 1), 3000000000LL);
    CHECK_EQ_INT(minimumCost(1, 1, &dummy, 0, &dummy, 0), 0);

    puts("3219. Minimum Cost for Cutting Cake II: OK");
    return 0;
}
