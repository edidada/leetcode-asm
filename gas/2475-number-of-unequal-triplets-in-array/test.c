#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int unequalTriplets(int *nums, int numsSize);

int main(void)
{
    int a1[] = {4, 4, 2, 4, 3};
    CHECK_EQ_INT(unequalTriplets(a1, 5), 3);

    int a2[] = {1, 1, 1, 1};
    CHECK_EQ_INT(unequalTriplets(a2, 4), 0);

    int a3[] = {1, 1, 1};
    CHECK_EQ_INT(unequalTriplets(a3, 3), 0);

    int a4[] = {1, 2, 3};
    CHECK_EQ_INT(unequalTriplets(a4, 3), 1);

    int a5[] = {1, 2, 3, 4};
    CHECK_EQ_INT(unequalTriplets(a5, 4), 4);

    int a6[] = {5, 5, 1, 2};
    CHECK_EQ_INT(unequalTriplets(a6, 4), 2);

    int a7[] = {1, 2};
    CHECK_EQ_INT(unequalTriplets(a7, 2), 0);

    puts("2475. Number of Unequal Triplets in Array: OK");
    return 0;
}
