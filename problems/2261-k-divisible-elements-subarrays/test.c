#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int countDistinct(int *nums, int numsSize, int k, int p);

int main(void)
{
    int a1[] = {2, 3, 4};
    CHECK_EQ_INT(countDistinct(a1, 3, 2, 2), 6);

    int a2[] = {1, 2, 3, 4};
    CHECK_EQ_INT(countDistinct(a2, 4, 4, 1), 10);

    int a3[] = {2, 2, 2};
    CHECK_EQ_INT(countDistinct(a3, 3, 1, 2), 1);

    int a4[] = {1, 2, 1};
    CHECK_EQ_INT(countDistinct(a4, 3, 1, 2), 5);

    int a5[] = {1, 1, 1};
    CHECK_EQ_INT(countDistinct(a5, 3, 0, 2), 3);

    puts("2261. K Divisible Elements Subarrays: OK");
    return 0;
}
