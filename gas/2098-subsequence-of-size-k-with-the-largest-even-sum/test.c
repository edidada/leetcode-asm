#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long largestEvenSum(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {4, 1, 5, 3, 1};
    CHECK_EQ_INT(largestEvenSum(a1, 5, 3), 12);

    int a2[] = {4, 6, 2};
    CHECK_EQ_INT(largestEvenSum(a2, 3, 3), 12);

    int a3[] = {1, 3, 5};
    CHECK_EQ_INT(largestEvenSum(a3, 3, 1), -1);

    int a4[] = {1, 2, 3, 4};
    CHECK_EQ_INT(largestEvenSum(a4, 4, 2), 6);

    int a5[] = {5, 5, 5};
    CHECK_EQ_INT(largestEvenSum(a5, 3, 3), -1);

    int a6[] = {2, 2, 2};
    CHECK_EQ_INT(largestEvenSum(a6, 3, 2), 4);

    puts("2098. Subsequence of Size K With the Largest Even Sum: OK");
    return 0;
}
