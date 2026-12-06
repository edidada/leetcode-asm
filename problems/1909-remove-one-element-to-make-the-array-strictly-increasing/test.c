#include <stdbool.h>
#include <stdint.h>
#include "test_util.h"

bool canBeIncreasing(int *nums, int numsSize);

int main(void)
{
    int a1[] = {1, 2, 10, 5, 7};
    CHECK(canBeIncreasing(a1, 5));

    int a2[] = {2, 3, 1, 2};
    CHECK(!canBeIncreasing(a2, 4));

    int a3[] = {1, 1, 1};
    CHECK(!canBeIncreasing(a3, 3));

    int a4[] = {1, 2, 3};
    CHECK(canBeIncreasing(a4, 3));

    int a5[] = {105, 924, 32, 968};
    CHECK(canBeIncreasing(a5, 4));

    int a6[] = {2, 1};
    CHECK(canBeIncreasing(a6, 2));

    int a7[] = {1};
    CHECK(canBeIncreasing(a7, 1));

    int a8[] = {10, 1, 2, 3, 4};
    CHECK(canBeIncreasing(a8, 5));

    puts("1909. Remove One Element to Make the Array Strictly Increasing: OK");
    return 0;
}
