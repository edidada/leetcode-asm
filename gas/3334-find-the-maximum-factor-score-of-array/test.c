#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

long long maxScore(int *nums, int numsSize);

int main(void)
{
    int a1[] = {2, 4, 8, 16};
    CHECK_EQ_INT(maxScore(a1, 4), 64LL);

    int a2[] = {1, 2, 3, 4, 5};
    CHECK_EQ_INT(maxScore(a2, 5), 60LL);

    int a3[] = {2, 3, 4};
    CHECK_EQ_INT(maxScore(a3, 3), 12LL);

    int a4[] = {7, 7};
    CHECK_EQ_INT(maxScore(a4, 2), 49LL);

    int a5[] = {2, 4};
    CHECK_EQ_INT(maxScore(a5, 2), 16LL);

    puts("3334. Find the Maximum Factor Score of Array: OK");
    return 0;
}
