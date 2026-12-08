#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxSum(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(maxSum(a1, 5), 15);

    int a2[] = {1, 1, 0, 1, 1};
    CHECK_EQ_INT(maxSum(a2, 5), 1);

    int a3[] = {-1, -2, -3};
    CHECK_EQ_INT(maxSum(a3, 3), -1);

    int a4[] = {-100, 1, 2, 2};
    CHECK_EQ_INT(maxSum(a4, 4), 3);

    int a5[] = {0, 0};
    CHECK_EQ_INT(maxSum(a5, 2), 0);

    int a6[] = {5};
    CHECK_EQ_INT(maxSum(a6, 1), 5);

    int a7[] = {2, 2, 2};
    CHECK_EQ_INT(maxSum(a7, 3), 2);

    puts("3487. Maximum Unique Subarray Sum After Deletion: OK");
    return 0;
}
