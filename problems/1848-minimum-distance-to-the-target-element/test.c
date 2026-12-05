#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int getMinDistance(int *nums, int numsSize, int target, int start);

int main(void)
{
    int a1[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(getMinDistance(a1, 5, 5, 3), 1);

    int a2[] = {1};
    CHECK_EQ_INT(getMinDistance(a2, 1, 1, 0), 0);

    int a3[] = {1, 1, 1, 1, 1, 1, 1, 1, 1, 1};
    CHECK_EQ_INT(getMinDistance(a3, 10, 1, 0), 0);

    int a4[] = {5, 4, 3, 2, 1};
    CHECK_EQ_INT(getMinDistance(a4, 5, 1, 0), 4);

    int a5[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(getMinDistance(a5, 5, 1, 2), 2);

    int a6[] = {2, 2, 2, 2};
    CHECK_EQ_INT(getMinDistance(a6, 4, 2, 1), 0);

    int a7[] = {3, 1, 3, 1, 3};
    CHECK_EQ_INT(getMinDistance(a7, 5, 3, 2), 0);

    int a8[] = {1, 2};
    CHECK_EQ_INT(getMinDistance(a8, 2, 2, 0), 1);

    int a9[] = {4, 5, 6, 7, 8, 9};
    CHECK_EQ_INT(getMinDistance(a9, 6, 9, 0), 5);

    int a10[] = {4, 5, 6, 7, 8, 9};
    CHECK_EQ_INT(getMinDistance(a10, 6, 4, 5), 5);

    puts("1848. Minimum Distance to the Target Element: OK");
    return 0;
}
