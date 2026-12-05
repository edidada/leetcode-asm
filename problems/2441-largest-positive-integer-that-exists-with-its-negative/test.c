#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int findMaxK(int *nums, int numsSize);

int main(void)
{
    int a1[] = {-1, 2, -3, 3};
    CHECK_EQ_INT(findMaxK(a1, 4), 3);

    int a2[] = {-1, 10, 6, 7, -7, 1};
    CHECK_EQ_INT(findMaxK(a2, 6), 7);

    int a3[] = {1, 2, 3, 4};
    CHECK_EQ_INT(findMaxK(a3, 4), -1);

    int a4[] = {-1, 1};
    CHECK_EQ_INT(findMaxK(a4, 2), 1);

    int a5[] = {0, 0};
    CHECK_EQ_INT(findMaxK(a5, 2), -1);

    int a6[] = {-5, 5, -6, 6, 7};
    CHECK_EQ_INT(findMaxK(a6, 5), 6);

    int a7[] = {-1000, 1000, 999, -999};
    CHECK_EQ_INT(findMaxK(a7, 4), 1000);

    puts("2441. Largest Positive Integer That Exists With Its Negative: OK");
    return 0;
}
