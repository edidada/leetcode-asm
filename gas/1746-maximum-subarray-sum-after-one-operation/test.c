#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxSumAfterOperation(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, -1, -4, -3};
    CHECK_EQ_INT(maxSumAfterOperation(a1, 4), 17);

    int a2[] = {1, -1, 1, 1, -1, -1, 1};
    CHECK_EQ_INT(maxSumAfterOperation(a2, 7), 4);

    int a3[] = {-1};
    CHECK_EQ_INT(maxSumAfterOperation(a3, 1), 1);

    int a4[] = {-2, -3, -4};
    CHECK_EQ_INT(maxSumAfterOperation(a4, 3), 16);

    int a5[] = {5};
    CHECK_EQ_INT(maxSumAfterOperation(a5, 1), 25);

    puts("1746. Maximum Subarray Sum After One Operation: OK");
    return 0;
}
