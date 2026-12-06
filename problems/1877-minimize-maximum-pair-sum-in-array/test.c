#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int minPairSum(int *nums, int numsSize);

int main(void)
{
    int a1[] = {3, 5, 2, 3};
    CHECK_EQ_INT(minPairSum(a1, 4), 7);

    int a2[] = {3, 5, 4, 2, 4, 6};
    CHECK_EQ_INT(minPairSum(a2, 6), 8);

    int a3[] = {1, 1};
    CHECK_EQ_INT(minPairSum(a3, 2), 2);

    int a4[] = {1, 2, 3, 4};
    CHECK_EQ_INT(minPairSum(a4, 4), 5);

    int a5[] = {4, 2, 1, 3};
    CHECK_EQ_INT(minPairSum(a5, 4), 5);

    puts("1877. Minimize Maximum Pair Sum in Array: OK");
    return 0;
}
