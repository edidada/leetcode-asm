#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int maxSumMinProduct(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 3, 2};
    CHECK_EQ_INT(maxSumMinProduct(a1, 4), 14);

    int a2[] = {2, 3, 3, 1, 2};
    CHECK_EQ_INT(maxSumMinProduct(a2, 5), 18);

    int a3[] = {1};
    CHECK_EQ_INT(maxSumMinProduct(a3, 1), 1);

    int a4[] = {5, 5, 5};
    CHECK_EQ_INT(maxSumMinProduct(a4, 3), 75);

    int a5[] = {1, 1, 1, 1};
    CHECK_EQ_INT(maxSumMinProduct(a5, 4), 4);

    puts("1856. Maximum Subarray Min-Product: OK");
    return 0;
}
