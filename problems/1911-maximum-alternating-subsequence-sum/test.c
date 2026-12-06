#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long maxAlternatingSum(int *nums, int numsSize);

int main(void)
{
    int a1[] = {4, 2, 5, 3};
    CHECK_EQ_INT(maxAlternatingSum(a1, 4), 7);

    int a2[] = {5, 6, 7, 8};
    CHECK_EQ_INT(maxAlternatingSum(a2, 4), 8);

    int a3[] = {6, 2, 1, 2, 4, 5};
    CHECK_EQ_INT(maxAlternatingSum(a3, 6), 10);

    int a4[] = {1};
    CHECK_EQ_INT(maxAlternatingSum(a4, 1), 1);

    int a5[] = {1, 2, 3};
    CHECK_EQ_INT(maxAlternatingSum(a5, 3), 3);

    int a6[] = {1000000000};
    CHECK_EQ_INT(maxAlternatingSum(a6, 1), 1000000000LL);

    puts("1911. Maximum Alternating Subsequence Sum: OK");
    return 0;
}
