#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

int arithmeticTriplets(int *nums, int numsSize, int diff);

int main(void)
{
    int a1[] = {0, 1, 4, 6, 7, 10};
    CHECK_EQ_INT(arithmeticTriplets(a1, 6, 3), 2);

    int a2[] = {4, 5, 6, 7, 8, 9};
    CHECK_EQ_INT(arithmeticTriplets(a2, 6, 2), 2);

    int a3[] = {0, 0, 0, 0};
    CHECK_EQ_INT(arithmeticTriplets(a3, 4, 1), 0);

    int a4[] = {0, 1, 2, 3, 4};
    CHECK_EQ_INT(arithmeticTriplets(a4, 5, 1), 3);

    int a5[] = {0, 1, 2};
    CHECK_EQ_INT(arithmeticTriplets(a5, 3, 1), 1);

    int a6[] = {1, 2, 3};
    CHECK_EQ_INT(arithmeticTriplets(a6, 3, 2), 0);

    puts("2367. Number of Arithmetic Triplets: OK");
    return 0;
}
