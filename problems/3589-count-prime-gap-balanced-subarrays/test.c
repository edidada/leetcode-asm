#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int primeSubarray(int *nums, int numsSize, int k);

int main(void)
{
    int a1[] = {1, 2, 3};
    CHECK_EQ_INT(primeSubarray(a1, 3, 1), 2);

    int a2[] = {2, 3, 5, 7};
    CHECK_EQ_INT(primeSubarray(a2, 4, 3), 4);

    int a3[] = {2, 3, 5, 7};
    CHECK_EQ_INT(primeSubarray(a3, 4, 1), 1);

    int a4[] = {4, 6, 8};
    CHECK_EQ_INT(primeSubarray(a4, 3, 0), 0);

    int a5[] = {2};
    CHECK_EQ_INT(primeSubarray(a5, 1, 5), 0);

    int a6[] = {2, 2, 2};
    CHECK_EQ_INT(primeSubarray(a6, 3, 0), 3);

    int a7[] = {5, 7, 11};
    CHECK_EQ_INT(primeSubarray(a7, 3, 2), 1);

    int a8[] = {5, 7, 11};
    CHECK_EQ_INT(primeSubarray(a8, 3, 6), 3);

    puts("3589. Count Prime-Gap Balanced Subarrays: OK");
    return 0;
}
