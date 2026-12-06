#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minimumAverageDifference(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 5, 3, 9, 5, 3};
    CHECK_EQ_INT(minimumAverageDifference(a1, 6), 3);

    int a2[] = {0};
    CHECK_EQ_INT(minimumAverageDifference(a2, 1), 0);

    int a3[] = {0, 0, 0, 0, 0};
    CHECK_EQ_INT(minimumAverageDifference(a3, 5), 0);

    int a4[] = {4, 2, 0};
    CHECK_EQ_INT(minimumAverageDifference(a4, 3), 2);

    int a5[] = {1, 2, 3, 4};
    CHECK_EQ_INT(minimumAverageDifference(a5, 4), 0);

    int a6[] = {1, 100};
    CHECK_EQ_INT(minimumAverageDifference(a6, 2), 1);

    puts("2256. Minimum Average Difference: OK");
    return 0;
}
