#include <stdbool.h>
#include <stdint.h>

#include "test_util.h"

int maxSum(int *nums, int numsSize, int k, int m);

int main(void)
{
    int a1[] = {1, 2, -1, 3, 4};
    CHECK_EQ_INT(maxSum(a1, 5, 2, 2), 10);

    int a2[] = {1, 2, 3};
    CHECK_EQ_INT(maxSum(a2, 3, 1, 2), 6);

    int a3[] = {-1, -2, -3};
    CHECK_EQ_INT(maxSum(a3, 3, 1, 1), -1);

    int a4[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(maxSum(a4, 5, 2, 1), 15);

    int a5[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(maxSum(a5, 5, 2, 2), 15);

    int a6[] = {1, 2, 3};
    CHECK_EQ_INT(maxSum(a6, 3, 2, 2), 0);

    puts("3473. Sum of K Subarrays With Length at Least M: OK");
    return 0;
}
