#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int getLargestOutlier(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 3, 5, 10};
    CHECK_EQ_INT(getLargestOutlier(a1, 4), 10);

    int a2[] = {-2, -1, -3, -6, 4};
    CHECK_EQ_INT(getLargestOutlier(a2, 5), 4);

    int a3[] = {1, 1, 1};
    CHECK_EQ_INT(getLargestOutlier(a3, 3), 1);

    int a4[] = {0, 0, 0};
    CHECK_EQ_INT(getLargestOutlier(a4, 3), 0);

    int a5[] = {2, 4, 6, 10};
    CHECK_EQ_INT(getLargestOutlier(a5, 4), 10);

    int a6[] = {6, 3, 2, 1};
    CHECK_EQ_INT(getLargestOutlier(a6, 4), 6);

    puts("3371. Identify the Largest Outlier in an Array: OK");
    return 0;
}
